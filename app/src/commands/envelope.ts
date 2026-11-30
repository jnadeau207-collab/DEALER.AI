// Command envelope (docs/doctrine/command-catalog.md, AGENTS rule 3).
import { COMMAND_CATALOG, type CommandType } from "./catalog.js";
import { canExecute, type ActionRisk, type Role } from "../kernel-ref/laws.js";

export interface Actor {
  readonly kind: "human" | "agent";
  readonly principal_id: string;
  readonly role: Role;
  readonly tenant_id: string;
}

export interface Approval {
  readonly approver_id: string;
  readonly approver_role: Role;
  readonly approved_at: string;
  readonly payload_hash: string;
}

export interface CommandEnvelope<P = unknown> {
  readonly command_id: string;
  readonly command_type: CommandType;
  readonly tenant_id: string;
  readonly idempotency_key: string;
  readonly risk: ActionRisk;
  readonly actor: Actor;
  readonly approval?: Approval;
  readonly expected_version?: number;
  readonly issued_at: string;
  readonly payload: P;
}

export type Rejection =
  | { code: "UNKNOWN_COMMAND" }
  | { code: "RISK_MISMATCH"; expected: ActionRisk; got: ActionRisk }
  | { code: "BAD_IDEMPOTENCY_KEY" }
  | { code: "ACTOR_KIND_ROLE_MISMATCH" }
  | { code: "APPROVER_NOT_HUMAN" }
  | { code: "APPROVAL_PAYLOAD_MISMATCH" }
  | { code: "NOT_PERMITTED" };

/** Maps tenant UUIDs to kernel Nats; only equality matters (core/CONTRACT.md K-12). */
export class TenantInterner {
  private readonly ids = new Map<string, number>();
  intern(id: string): number {
    let n = this.ids.get(id);
    if (n === undefined) {
      n = this.ids.size;
      this.ids.set(id, n);
    }
    return n;
  }
}

const AGENT_ROLES: ReadonlySet<Role> = new Set(["AgentTier1", "AgentTier2"]);

/**
 * Pre-transaction admission check. The DB re-checks tenant (RLS) and the
 * agent/tier rules (command_log CHECK constraints) inside the transaction.
 */
export function admit(
  env: CommandEnvelope,
  payloadHash: string,
  interner: TenantInterner,
): { ok: true } | { ok: false; rejection: Rejection } {
  const spec = COMMAND_CATALOG[env.command_type];
  if (!spec) return { ok: false, rejection: { code: "UNKNOWN_COMMAND" } };
  if (spec.risk !== env.risk) {
    return { ok: false, rejection: { code: "RISK_MISMATCH", expected: spec.risk, got: env.risk } };
  }
  if (env.idempotency_key.length < 1 || env.idempotency_key.length > 128) {
    return { ok: false, rejection: { code: "BAD_IDEMPOTENCY_KEY" } };
  }
  const isAgentRole = AGENT_ROLES.has(env.actor.role);
  if ((env.actor.kind === "agent") !== isAgentRole) {
    return { ok: false, rejection: { code: "ACTOR_KIND_ROLE_MISMATCH" } };
  }
  // K-11: an approval only counts if a human approved this exact payload.
  let humanApproved = false;
  if (env.approval) {
    if (AGENT_ROLES.has(env.approval.approver_role)) {
      return { ok: false, rejection: { code: "APPROVER_NOT_HUMAN" } };
    }
    if (env.approval.payload_hash !== payloadHash) {
      return { ok: false, rejection: { code: "APPROVAL_PAYLOAD_MISMATCH" } };
    }
    humanApproved = true;
  }
  const allowed = canExecute({
    actor_tenant: interner.intern(env.actor.tenant_id),
    target_tenant: interner.intern(env.tenant_id),
    role: env.actor.role,
    risk: spec.risk,
    human_approved: humanApproved,
  });
  return allowed ? { ok: true } : { ok: false, rejection: { code: "NOT_PERMITTED" } };
}
