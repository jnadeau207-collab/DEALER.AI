-- DEALER.AI — 0001 Foundation
-- Tenancy, accounts, periods, append-only ledgers, events/outbox,
-- idempotency, audit log. Enforces ADR-0003 (RLS), ADR-0004 (append-only,
-- balanced journals), ADR-0005 (integer cents).

BEGIN;

CREATE SCHEMA IF NOT EXISTS app;

-- Roles ---------------------------------------------------------------------
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'dealer_app') THEN
    CREATE ROLE dealer_app NOLOGIN NOBYPASSRLS;
  END IF;
END $$;

GRANT USAGE ON SCHEMA app TO dealer_app;

-- Current tenant helper: fails closed (NULL => no rows match).
CREATE OR REPLACE FUNCTION app.current_tenant() RETURNS uuid
LANGUAGE sql STABLE AS $$
  SELECT NULLIF(current_setting('app.tenant_id', true), '')::uuid
$$;

-- Generic guards --------------------------------------------------------------
CREATE OR REPLACE FUNCTION app.reject_mutation() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION 'append-only table %: % is not permitted', TG_TABLE_NAME, TG_OP
    USING ERRCODE = 'check_violation';
END $$;

-- Tenancy -------------------------------------------------------------------
CREATE TABLE app.tenants (
  id          uuid PRIMARY KEY,
  name        text NOT NULL,
  created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE app.entities (
  tenant_id   uuid NOT NULL REFERENCES app.tenants(id),
  id          uuid NOT NULL,
  legal_name  text NOT NULL,
  ordinal     int  NOT NULL CHECK (ordinal BETWEEN 0 AND 99999),
  PRIMARY KEY (tenant_id, id),
  UNIQUE (tenant_id, ordinal)
);

CREATE TABLE app.stores (
  tenant_id   uuid NOT NULL,
  id          uuid NOT NULL,
  entity_id   uuid NOT NULL,
  name        text NOT NULL,
  timezone    text NOT NULL DEFAULT 'America/New_York',
  PRIMARY KEY (tenant_id, id),
  FOREIGN KEY (tenant_id, entity_id) REFERENCES app.entities(tenant_id, id)
);

-- Chart of accounts -----------------------------------------------------------
CREATE TYPE app.account_kind AS ENUM ('asset','liability','equity','revenue','cogs','expense');
CREATE TYPE app.posting_side AS ENUM ('Debit','Credit');

CREATE TABLE app.accounts (
  tenant_id      uuid NOT NULL,
  entity_id      uuid NOT NULL,
  number         int  NOT NULL CHECK (number BETWEEN 1000 AND 9999),
  name           text NOT NULL,
  kind           app.account_kind NOT NULL,
  normal_side    app.posting_side NOT NULL,
  is_control     boolean NOT NULL DEFAULT false,
  control_owner  text,            -- subledger command family allowed to post
  requires_dept  boolean NOT NULL DEFAULT false,
  active         boolean NOT NULL DEFAULT true,
  PRIMARY KEY (tenant_id, entity_id, number),
  FOREIGN KEY (tenant_id, entity_id) REFERENCES app.entities(tenant_id, id),
  CHECK (NOT is_control OR control_owner IS NOT NULL)
);

-- Periods -------------------------------------------------------------------
CREATE TYPE app.period_status AS ENUM ('Open','SoftClosed','Closed');

CREATE TABLE app.periods (
  tenant_id   uuid NOT NULL,
  entity_id   uuid NOT NULL,
  starts_on   date NOT NULL,
  ends_on     date NOT NULL,
  status      app.period_status NOT NULL DEFAULT 'Open',
  PRIMARY KEY (tenant_id, entity_id, starts_on),
  FOREIGN KEY (tenant_id, entity_id) REFERENCES app.entities(tenant_id, id),
  CHECK (ends_on >= starts_on)
);

-- Commands & idempotency -----------------------------------------------------
CREATE TYPE app.action_risk AS ENUM ('Tier1ReadOrDraft','Tier2ApprovalRequired','Tier3HardBlocked');
CREATE TYPE app.role AS ENUM ('Admin','Manager','Staff','AgentTier1','AgentTier2');

CREATE TABLE app.command_log (
  tenant_id        uuid NOT NULL,
  command_id       uuid NOT NULL,
  command_type     text NOT NULL,
  idempotency_key  text NOT NULL CHECK (length(idempotency_key) BETWEEN 1 AND 128),
  risk             app.action_risk NOT NULL,
  actor_role       app.role NOT NULL,
  actor_id         uuid NOT NULL,
  approver_id      uuid,
  payload_hash     bytea NOT NULL,
  result           jsonb,
  issued_at        timestamptz NOT NULL,
  recorded_at      timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (tenant_id, command_id),
  UNIQUE (tenant_id, command_type, idempotency_key),
  -- Law 5 at storage level: agents never execute Tier 3; agent Tier 2 needs a human approver.
  CHECK (NOT (actor_role IN ('AgentTier1','AgentTier2') AND risk = 'Tier3HardBlocked')),
  CHECK (NOT (actor_role = 'AgentTier1' AND risk = 'Tier2ApprovalRequired')),
  CHECK (NOT (actor_role = 'AgentTier2' AND risk = 'Tier2ApprovalRequired' AND approver_id IS NULL)),
  CHECK (NOT (actor_role IN ('Manager','Staff') AND risk = 'Tier3HardBlocked'))
);

-- Journal (append-only) -------------------------------------------------------
CREATE TABLE app.journal_entries (
  tenant_id        uuid NOT NULL,
  id               uuid NOT NULL,
  entity_id        uuid NOT NULL,
  idempotency_key  text NOT NULL,
  accounting_date  date NOT NULL,
  command_id       uuid NOT NULL,
  source_type      text NOT NULL,
  source_id        uuid,
  reverses_entry   uuid,
  memo             text,
  created_at       timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (tenant_id, id),
  UNIQUE (tenant_id, idempotency_key),
  FOREIGN KEY (tenant_id, entity_id) REFERENCES app.entities(tenant_id, id),
  FOREIGN KEY (tenant_id, command_id) REFERENCES app.command_log(tenant_id, command_id),
  FOREIGN KEY (tenant_id, reverses_entry) REFERENCES app.journal_entries(tenant_id, id)
);

CREATE TABLE app.journal_lines (
  tenant_id       uuid NOT NULL,
  entry_id        uuid NOT NULL,
  line_no         int  NOT NULL CHECK (line_no >= 1),
  entity_id       uuid NOT NULL,
  account_number  int  NOT NULL,
  store_id        uuid,
  dept            text CHECK (dept IN ('01','02','03','04','05','06','09')),
  side            app.posting_side NOT NULL,
  cents           bigint NOT NULL CHECK (cents > 0),          -- K-01: no zero lines
  PRIMARY KEY (tenant_id, entry_id, line_no),
  FOREIGN KEY (tenant_id, entry_id) REFERENCES app.journal_entries(tenant_id, id),
  FOREIGN KEY (tenant_id, entity_id, account_number) REFERENCES app.accounts(tenant_id, entity_id, number)
);
CREATE INDEX ON app.journal_lines (tenant_id, entity_id, account_number);

-- Line validation: same entity as header, active account, dept rule,
-- control-account ownership, open period.
CREATE OR REPLACE FUNCTION app.validate_journal_line() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
  hdr   app.journal_entries%ROWTYPE;
  acct  app.accounts%ROWTYPE;
  cmd_type text;
  pstatus app.period_status;
BEGIN
  SELECT * INTO hdr FROM app.journal_entries
   WHERE tenant_id = NEW.tenant_id AND id = NEW.entry_id;
  IF hdr.entity_id <> NEW.entity_id THEN
    RAISE EXCEPTION 'journal line entity differs from entry entity' USING ERRCODE = 'check_violation';
  END IF;

  SELECT * INTO acct FROM app.accounts
   WHERE tenant_id = NEW.tenant_id AND entity_id = NEW.entity_id AND number = NEW.account_number;
  IF NOT acct.active THEN
    RAISE EXCEPTION 'account % is inactive', NEW.account_number USING ERRCODE = 'check_violation';
  END IF;
  IF acct.requires_dept AND NEW.dept IS NULL THEN
    RAISE EXCEPTION 'account % requires a department', NEW.account_number USING ERRCODE = 'check_violation';
  END IF;

  IF acct.is_control THEN
    SELECT command_type INTO cmd_type FROM app.command_log
     WHERE tenant_id = hdr.tenant_id AND command_id = hdr.command_id;
    IF cmd_type IS DISTINCT FROM acct.control_owner
       AND split_part(cmd_type, '.', 1) IS DISTINCT FROM acct.control_owner THEN
      RAISE EXCEPTION 'control account % may only be posted by %, not %',
        NEW.account_number, acct.control_owner, cmd_type USING ERRCODE = 'check_violation';
    END IF;
  END IF;

  SELECT status INTO pstatus FROM app.periods
   WHERE tenant_id = hdr.tenant_id AND entity_id = hdr.entity_id
     AND hdr.accounting_date BETWEEN starts_on AND ends_on;
  IF pstatus IS NULL OR pstatus = 'Closed' THEN
    RAISE EXCEPTION 'no open period for %', hdr.accounting_date USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END $$;

CREATE TRIGGER journal_lines_validate BEFORE INSERT ON app.journal_lines
  FOR EACH ROW EXECUTE FUNCTION app.validate_journal_line();

-- Balance check at commit (deferred): Σ debits = Σ credits, ≥1 of each.
CREATE OR REPLACE FUNCTION app.check_entry_balanced() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
  dr bigint; cr bigint; ndr int; ncr int;
  t uuid := NEW.tenant_id;
  e uuid;
BEGIN
  IF TG_TABLE_NAME = 'journal_entries' THEN
    e := NEW.id;
  ELSE
    e := NEW.entry_id;
  END IF;
  SELECT COALESCE(SUM(cents) FILTER (WHERE side = 'Debit'), 0),
         COALESCE(SUM(cents) FILTER (WHERE side = 'Credit'), 0),
         COUNT(*) FILTER (WHERE side = 'Debit'),
         COUNT(*) FILTER (WHERE side = 'Credit')
    INTO dr, cr, ndr, ncr
    FROM app.journal_lines WHERE tenant_id = t AND entry_id = e;
  IF ndr = 0 OR ncr = 0 THEN
    RAISE EXCEPTION 'journal entry % must have at least one debit and one credit', e
      USING ERRCODE = 'check_violation';
  END IF;
  IF dr <> cr THEN
    RAISE EXCEPTION 'journal entry % unbalanced: debits % <> credits %', e, dr, cr
      USING ERRCODE = 'check_violation';
  END IF;
  RETURN NULL;
END $$;

CREATE CONSTRAINT TRIGGER journal_entries_balanced
  AFTER INSERT ON app.journal_entries DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION app.check_entry_balanced();
CREATE CONSTRAINT TRIGGER journal_lines_balanced
  AFTER INSERT ON app.journal_lines DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION app.check_entry_balanced();

-- Inventory movements (append-only parts subledger) ------------------------
CREATE TABLE app.inventory_movements (
  tenant_id        uuid NOT NULL,
  id               uuid NOT NULL,
  store_id         uuid NOT NULL,
  item_id          uuid NOT NULL,
  movement_type    text NOT NULL,
  qty              numeric(18,4) NOT NULL,
  extended_cents   bigint NOT NULL,        -- signed value effect on 1300
  journal_entry_id uuid,
  command_id       uuid NOT NULL,
  created_at       timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (tenant_id, id),
  FOREIGN KEY (tenant_id, store_id) REFERENCES app.stores(tenant_id, id),
  FOREIGN KEY (tenant_id, journal_entry_id) REFERENCES app.journal_entries(tenant_id, id),
  FOREIGN KEY (tenant_id, command_id) REFERENCES app.command_log(tenant_id, command_id)
);

-- Consent ledger (append-only) ----------------------------------------------
CREATE TABLE app.consent_events (
  tenant_id        uuid NOT NULL,
  id               uuid NOT NULL,
  contact_point_id uuid NOT NULL,
  channel          text NOT NULL CHECK (channel IN ('sms','voice','email')),
  purpose          text NOT NULL CHECK (purpose IN ('transactional','marketing')),
  event            text NOT NULL CHECK (event IN ('granted','revoked')),
  evidence         jsonb NOT NULL,         -- disclosure text version, source, ip/device, artifact ref
  occurred_at      timestamptz NOT NULL,
  command_id       uuid NOT NULL,
  PRIMARY KEY (tenant_id, id),
  FOREIGN KEY (tenant_id, command_id) REFERENCES app.command_log(tenant_id, command_id)
);

-- Domain events & outbox ----------------------------------------------------
CREATE TABLE app.domain_events (
  tenant_id     uuid NOT NULL,
  seq           bigint GENERATED ALWAYS AS IDENTITY,
  event_type    text NOT NULL,
  aggregate_id  uuid NOT NULL,
  payload       jsonb NOT NULL,
  command_id    uuid NOT NULL,
  occurred_at   timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (tenant_id, seq)
);

CREATE TABLE app.outbox (
  tenant_id     uuid NOT NULL,
  id            uuid NOT NULL,
  destination   text NOT NULL,
  payload       jsonb NOT NULL,
  idempotency_key text NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now(),
  dispatched_at timestamptz,
  attempts      int NOT NULL DEFAULT 0,
  PRIMARY KEY (tenant_id, id)
);

-- Audit log (append-only, hash-chained per tenant) --------------------------
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE app.audit_log (
  tenant_id    uuid NOT NULL,
  seq          bigint GENERATED ALWAYS AS IDENTITY,
  principal_id uuid NOT NULL,
  action       text NOT NULL,
  target       text NOT NULL,
  purpose      text,
  at           timestamptz NOT NULL DEFAULT now(),
  prev_hash    bytea,
  hash         bytea,
  PRIMARY KEY (tenant_id, seq)
);

CREATE OR REPLACE FUNCTION app.audit_chain() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
  PERFORM pg_advisory_xact_lock(hashtext('audit:' || NEW.tenant_id::text));
  SELECT hash INTO NEW.prev_hash FROM app.audit_log
   WHERE tenant_id = NEW.tenant_id ORDER BY seq DESC LIMIT 1;
  NEW.hash := digest(
    COALESCE(NEW.prev_hash, '\x'::bytea) ||
    convert_to(concat_ws('|', NEW.tenant_id, NEW.principal_id, NEW.action, NEW.target,
                         NEW.purpose, NEW.at), 'UTF8'),
    'sha256');
  RETURN NEW;
END $$;

CREATE TRIGGER audit_log_chain BEFORE INSERT ON app.audit_log
  FOR EACH ROW EXECUTE FUNCTION app.audit_chain();

-- Append-only enforcement ---------------------------------------------------
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['command_log','journal_entries','journal_lines',
                           'inventory_movements','consent_events',
                           'domain_events','audit_log']
  LOOP
    EXECUTE format('CREATE TRIGGER %I BEFORE UPDATE OR DELETE ON app.%I
                    FOR EACH ROW EXECUTE FUNCTION app.reject_mutation()', t || '_append_only', t);
    EXECUTE format('CREATE TRIGGER %I BEFORE TRUNCATE ON app.%I
                    FOR EACH STATEMENT EXECUTE FUNCTION app.reject_mutation()', t || '_no_truncate', t);
    EXECUTE format('GRANT SELECT, INSERT ON app.%I TO dealer_app', t);
  END LOOP;
END $$;

-- Mutable tables: normal grants (no DELETE on accounts/periods; deactivate instead).
GRANT SELECT ON app.tenants TO dealer_app;
GRANT SELECT, INSERT, UPDATE ON app.entities, app.stores, app.accounts, app.periods TO dealer_app;
GRANT SELECT, INSERT, UPDATE ON app.outbox TO dealer_app;

-- Row-level security on every tenant table ----------------------------------
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['entities','stores','accounts','periods','command_log',
                           'journal_entries','journal_lines','inventory_movements',
                           'consent_events','domain_events','outbox','audit_log']
  LOOP
    EXECUTE format('ALTER TABLE app.%I ENABLE ROW LEVEL SECURITY', t);
    EXECUTE format('ALTER TABLE app.%I FORCE ROW LEVEL SECURITY', t);
    EXECUTE format('CREATE POLICY tenant_isolation ON app.%I
                    USING (tenant_id = app.current_tenant())
                    WITH CHECK (tenant_id = app.current_tenant())', t);
  END LOOP;
END $$;

ALTER TABLE app.tenants ENABLE ROW LEVEL SECURITY;
ALTER TABLE app.tenants FORCE ROW LEVEL SECURITY;
CREATE POLICY tenant_self ON app.tenants USING (id = app.current_tenant());

-- Reconciliation view: control account balance per entity (signed, debit-positive).
CREATE VIEW app.gl_balances WITH (security_invoker = true) AS
SELECT tenant_id, entity_id, account_number,
       SUM(CASE side WHEN 'Debit' THEN cents ELSE -cents END) AS balance_cents
  FROM app.journal_lines
 GROUP BY tenant_id, entity_id, account_number;
GRANT SELECT ON app.gl_balances TO dealer_app;

COMMIT;
