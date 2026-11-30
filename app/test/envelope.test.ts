import { test } from "node:test";
import assert from "node:assert/strict";
import { admit, TenantInterner, type CommandEnvelope } from "../src/commands/envelope.js";
import { COMMAND_CATALOG } from "../src/commands/catalog.js";

const T = "00000000-0000-0000-0000-0000000000a1";
const base = (over: Partial<CommandEnvelope> = {}): CommandEnvelope => ({
  command_id: "c1",
  command_type: "ReceivePurchaseOrder",
  tenant_id: T,
  idempotency_key: "rcv-1",
  risk: "Tier2ApprovalRequired",
  actor: { kind: "agent", principal_id: "agent-1", role: "AgentTier2", tenant_id: T },
  issued_at: "2026-11-30T12:00:00Z",
  payload: {},
  ...over,
});

test("every catalog entry declares a risk tier", () => {
  for (const [name, spec] of Object.entries(COMMAND_CATALOG)) {
    assert.match(spec.risk, /^Tier[123]/, name);
  }
});

test("agent Tier 2 without approval is refused; with human approval of the same payload it is admitted", () => {
  const i = new TenantInterner();
  assert.deepEqual(admit(base(), "h1", i), { ok: false, rejection: { code: "NOT_PERMITTED" } });
  const approved = base({ approval: { approver_id: "u1", approver_role: "Manager", approved_at: "x", payload_hash: "h1" } });
  assert.deepEqual(admit(approved, "h1", i), { ok: true });
  assert.equal(admit(approved, "h2", i).ok, false, "edited payload invalidates approval");
});

test("an agent cannot approve an agent", () => {
  const env = base({ approval: { approver_id: "a2", approver_role: "AgentTier2", approved_at: "x", payload_hash: "h" } });
  assert.deepEqual(admit(env, "h", new TenantInterner()), { ok: false, rejection: { code: "APPROVER_NOT_HUMAN" } });
});

test("declared risk must match the catalog", () => {
  const env = base({ risk: "Tier1ReadOrDraft" });
  assert.equal(admit(env, "h", new TenantInterner()).ok, false);
});

test("Tier 3 is refused for agents even with approval, and for staff", () => {
  const i = new TenantInterner();
  const approval = { approver_id: "u1", approver_role: "Admin" as const, approved_at: "x", payload_hash: "h" };
  assert.equal(admit(base({ command_type: "SendMessageWithoutConsent", risk: "Tier3HardBlocked", approval }), "h", i).ok, false);
  const staff = { kind: "human" as const, principal_id: "u2", role: "Staff" as const, tenant_id: T };
  assert.equal(admit(base({ command_type: "PostControlAccountJournal", risk: "Tier3HardBlocked", actor: staff }), "h", i).ok, false);
});

test("cross-tenant actor is refused", () => {
  const actor = { kind: "human" as const, principal_id: "u3", role: "Admin" as const, tenant_id: "other-tenant" };
  assert.deepEqual(admit(base({ actor }), "h", new TenantInterner()), { ok: false, rejection: { code: "NOT_PERMITTED" } });
});

test("actor kind must agree with role", () => {
  const actor = { kind: "human" as const, principal_id: "u4", role: "AgentTier1" as const, tenant_id: T };
  assert.equal(admit(base({ actor }), "h", new TenantInterner()).ok, false);
});
