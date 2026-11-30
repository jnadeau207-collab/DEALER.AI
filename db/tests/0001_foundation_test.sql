-- Tests for 0001_foundation. Run via db/tests/run.sh against a throwaway cluster.
-- Each scenario asserts success or the expected failure. Synthetic data only.
\set ON_ERROR_STOP on

-- Fixture (as superuser: bypasses RLS to seed two tenants) -------------------
INSERT INTO app.tenants VALUES
  ('00000000-0000-0000-0000-0000000000a1','Synthetic Tenant A'),
  ('00000000-0000-0000-0000-0000000000b1','Synthetic Tenant B');
INSERT INTO app.entities VALUES
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2','A Motorsports LLC',0),
  ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000b2','B Marine Inc',0);
INSERT INTO app.stores VALUES
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a3','00000000-0000-0000-0000-0000000000a2','A Main'),
  ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000b3','00000000-0000-0000-0000-0000000000b2','B Main');
INSERT INTO app.accounts (tenant_id, entity_id, number, name, kind, normal_side, is_control, control_owner, requires_dept) VALUES
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',1010,'Undeposited Funds','asset','Debit',false,NULL,false),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',1300,'Parts Inventory','asset','Debit',true,'Parts',false),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',4400,'Sales - Parts','revenue','Credit',false,NULL,true),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',5400,'COGS - Parts','cogs','Debit',false,NULL,true),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',2200,'Sales Tax Payable','liability','Credit',true,'Parts',false),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',6900,'Professional Fees','expense','Debit',false,NULL,true),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2',1000,'Operating Checking','asset','Debit',false,NULL,false);
INSERT INTO app.periods VALUES
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2','2026-11-01','2026-11-30','Open'),
  ('00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000a2','2026-10-01','2026-10-31','Closed');

-- Everything below runs as the application role inside tenant A.
SET ROLE dealer_app;

CREATE OR REPLACE FUNCTION pg_temp.expect_fail(sql text, needle text) RETURNS void
LANGUAGE plpgsql AS $$
BEGIN
  BEGIN
    EXECUTE sql;
  EXCEPTION WHEN OTHERS THEN
    IF position(needle IN SQLERRM) = 0 THEN
      RAISE EXCEPTION 'expected failure containing "%", got: %', needle, SQLERRM;
    END IF;
    RAISE NOTICE 'ok (rejected): %', needle;
    RETURN;
  END;
  RAISE EXCEPTION 'expected failure containing "%", but statement succeeded', needle;
END $$;

-- T1: fail closed without tenant context.
DO $$ BEGIN
  IF (SELECT count(*) FROM app.accounts) <> 0 THEN
    RAISE EXCEPTION 'T1 failed: rows visible without tenant context';
  END IF;
  RAISE NOTICE 'ok T1: no rows without tenant';
END $$;

-- T2: balanced counter sale posts (P-03).
BEGIN;
SET LOCAL app.tenant_id = '00000000-0000-0000-0000-0000000000a1';
INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
VALUES (app.current_tenant(),'10000000-0000-0000-0000-000000000001','Parts.PostPartsInvoice','inv-1','Tier2ApprovalRequired','Staff','20000000-0000-0000-0000-000000000001','\x01',now());
INSERT INTO app.journal_entries (tenant_id,id,entity_id,idempotency_key,accounting_date,command_id,source_type)
VALUES (app.current_tenant(),'30000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-0000000000a2','inv-1','2026-11-15','10000000-0000-0000-0000-000000000001','parts_invoice');
INSERT INTO app.journal_lines VALUES
 (app.current_tenant(),'30000000-0000-0000-0000-000000000001',1,'00000000-0000-0000-0000-0000000000a2',1010,NULL,NULL,'Debit',10700),
 (app.current_tenant(),'30000000-0000-0000-0000-000000000001',2,'00000000-0000-0000-0000-0000000000a2',5400,NULL,'04','Debit',6000),
 (app.current_tenant(),'30000000-0000-0000-0000-000000000001',3,'00000000-0000-0000-0000-0000000000a2',4400,NULL,'04','Credit',10000),
 (app.current_tenant(),'30000000-0000-0000-0000-000000000001',4,'00000000-0000-0000-0000-0000000000a2',2200,NULL,NULL,'Credit',700),
 (app.current_tenant(),'30000000-0000-0000-0000-000000000001',5,'00000000-0000-0000-0000-0000000000a2',1300,NULL,NULL,'Credit',6000);
COMMIT;
\echo ok T2: balanced entry committed

-- T3: unbalanced entry rejected at commit.
DO $$ BEGIN
  PERFORM set_config('app.tenant_id','00000000-0000-0000-0000-0000000000a1', true);
  INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(),'10000000-0000-0000-0000-000000000002','Accounting.PostManualJournal','je-2','Tier2ApprovalRequired','Manager','20000000-0000-0000-0000-000000000001','\x02',now());
  INSERT INTO app.journal_entries (tenant_id,id,entity_id,idempotency_key,accounting_date,command_id,source_type)
  VALUES (app.current_tenant(),'30000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-0000000000a2','je-2','2026-11-15','10000000-0000-0000-0000-000000000002','manual');
  INSERT INTO app.journal_lines VALUES
   (app.current_tenant(),'30000000-0000-0000-0000-000000000002',1,'00000000-0000-0000-0000-0000000000a2',6900,NULL,'09','Debit',500),
   (app.current_tenant(),'30000000-0000-0000-0000-000000000002',2,'00000000-0000-0000-0000-0000000000a2',1000,NULL,NULL,'Credit',499);
  SET CONSTRAINTS ALL IMMEDIATE;
  RAISE EXCEPTION 'T3 failed: unbalanced entry accepted';
EXCEPTION WHEN check_violation THEN
  IF position('unbalanced' IN SQLERRM) = 0 THEN RAISE; END IF;
  RAISE NOTICE 'ok T3: unbalanced rejected';
END $$;

-- T4: manual journal cannot touch a control account (K-02).
DO $$ BEGIN
  PERFORM set_config('app.tenant_id','00000000-0000-0000-0000-0000000000a1', true);
  INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(),'10000000-0000-0000-0000-000000000003','Accounting.PostManualJournal','je-3','Tier2ApprovalRequired','Manager','20000000-0000-0000-0000-000000000001','\x03',now());
  INSERT INTO app.journal_entries (tenant_id,id,entity_id,idempotency_key,accounting_date,command_id,source_type)
  VALUES (app.current_tenant(),'30000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-0000000000a2','je-3','2026-11-15','10000000-0000-0000-0000-000000000003','manual');
  INSERT INTO app.journal_lines VALUES
   (app.current_tenant(),'30000000-0000-0000-0000-000000000003',1,'00000000-0000-0000-0000-0000000000a2',1300,NULL,NULL,'Debit',100);
  RAISE EXCEPTION 'T4 failed';
EXCEPTION WHEN check_violation THEN
  IF position('control account' IN SQLERRM) = 0 THEN RAISE; END IF;
  RAISE NOTICE 'ok T4: control account protected';
END $$;

-- T5: closed period rejected.
DO $$ BEGIN
  PERFORM set_config('app.tenant_id','00000000-0000-0000-0000-0000000000a1', true);
  INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(),'10000000-0000-0000-0000-000000000004','Accounting.PostManualJournal','je-4','Tier2ApprovalRequired','Manager','20000000-0000-0000-0000-000000000001','\x04',now());
  INSERT INTO app.journal_entries (tenant_id,id,entity_id,idempotency_key,accounting_date,command_id,source_type)
  VALUES (app.current_tenant(),'30000000-0000-0000-0000-000000000004','00000000-0000-0000-0000-0000000000a2','je-4','2026-10-15','10000000-0000-0000-0000-000000000004','manual');
  INSERT INTO app.journal_lines VALUES
   (app.current_tenant(),'30000000-0000-0000-0000-000000000004',1,'00000000-0000-0000-0000-0000000000a2',6900,NULL,'09','Debit',100);
  RAISE EXCEPTION 'T5 failed';
EXCEPTION WHEN check_violation THEN
  IF position('no open period' IN SQLERRM) = 0 THEN RAISE; END IF;
  RAISE NOTICE 'ok T5: closed period rejected';
END $$;

-- T6: posted rows are immutable (UPDATE/DELETE rejected).
SET app.tenant_id = '00000000-0000-0000-0000-0000000000a1';
SELECT pg_temp.expect_fail($q$UPDATE app.journal_lines SET cents = 1 WHERE line_no = 1$q$, 'permission denied');
SELECT pg_temp.expect_fail($q$DELETE FROM app.journal_entries$q$, 'permission denied');
RESET ROLE;
-- Even the table owner is stopped by the trigger.
SELECT pg_temp.expect_fail($q$UPDATE app.journal_lines SET cents = 1 WHERE line_no = 1$q$, 'append-only');
SELECT pg_temp.expect_fail($q$DELETE FROM app.journal_entries$q$, 'append-only');
SELECT pg_temp.expect_fail($q$TRUNCATE app.journal_lines CASCADE$q$, 'append-only');
SET ROLE dealer_app;

-- T7: agents can never record Tier 3; AgentTier1 never Tier 2; AgentTier2 Tier 2 needs approver.
SELECT pg_temp.expect_fail($q$INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(), gen_random_uuid(),'Accounting.ReopenClosedPeriod','x1','Tier3HardBlocked','AgentTier2',gen_random_uuid(),'\x00',now())$q$, 'command_log_check');
SELECT pg_temp.expect_fail($q$INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(), gen_random_uuid(),'Parts.ReceivePurchaseOrder','x2','Tier2ApprovalRequired','AgentTier1',gen_random_uuid(),'\x00',now())$q$, 'check');
SELECT pg_temp.expect_fail($q$INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(), gen_random_uuid(),'Parts.ReceivePurchaseOrder','x3','Tier2ApprovalRequired','AgentTier2',gen_random_uuid(),'\x00',now())$q$, 'check');

-- T8: idempotency key reuse rejected.
SELECT pg_temp.expect_fail($q$INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES (app.current_tenant(), gen_random_uuid(),'Parts.PostPartsInvoice','inv-1','Tier2ApprovalRequired','Staff',gen_random_uuid(),'\x00',now())$q$, 'duplicate key');

-- T9: cross-tenant isolation — tenant B sees nothing of A and cannot write as A.
SET app.tenant_id = '00000000-0000-0000-0000-0000000000b1';
DO $$ BEGIN
  IF (SELECT count(*) FROM app.journal_entries) <> 0 OR (SELECT count(*) FROM app.accounts) <> 0 THEN
    RAISE EXCEPTION 'T9 failed: cross-tenant rows visible';
  END IF;
  RAISE NOTICE 'ok T9: tenant B sees no tenant A rows';
END $$;
SELECT pg_temp.expect_fail($q$INSERT INTO app.command_log (tenant_id, command_id, command_type, idempotency_key, risk, actor_role, actor_id, payload_hash, issued_at)
  VALUES ('00000000-0000-0000-0000-0000000000a1', gen_random_uuid(),'Parts.PostPartsInvoice','spoof','Tier1ReadOrDraft','Staff',gen_random_uuid(),'\x00',now())$q$, 'row-level security');

-- T10: GL balance view reflects the posted sale (tenant A).
SET app.tenant_id = '00000000-0000-0000-0000-0000000000a1';
DO $$ BEGIN
  IF (SELECT balance_cents FROM app.gl_balances WHERE account_number = 1300) <> -6000 THEN
    RAISE EXCEPTION 'T10 failed: 1300 balance wrong';
  END IF;
  RAISE NOTICE 'ok T10: gl_balances correct';
END $$;

-- T11: audit log is hash-chained.
INSERT INTO app.audit_log (tenant_id, principal_id, action, target) VALUES
  (app.current_tenant(), gen_random_uuid(), 'reveal', 'party_sensitive:ssn'),
  (app.current_tenant(), gen_random_uuid(), 'export', 'customers');
DO $$ BEGIN
  IF (SELECT count(*) FROM app.audit_log a JOIN app.audit_log b
        ON b.tenant_id = a.tenant_id AND b.seq > a.seq AND b.prev_hash = a.hash) <> 1 THEN
    RAISE EXCEPTION 'T11 failed: audit chain broken';
  END IF;
  RAISE NOTICE 'ok T11: audit chain links';
END $$;

\echo ALL FOUNDATION TESTS PASSED
