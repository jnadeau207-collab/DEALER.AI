// TypeScript reference implementation of core/LAWS.bend (ADR-0002).
// Semantics must stay identical to the Bend kernel; see core/CONTRACT.md.
// Strengthened checks proposed in core/KERNEL_REVIEW.md are separate
// functions (wellFormed) so the v0 law stays a faithful mirror.

export type Role = "Admin" | "Manager" | "Staff" | "AgentTier1" | "AgentTier2";
export type ActionRisk = "Tier1ReadOrDraft" | "Tier2ApprovalRequired" | "Tier3HardBlocked";
export type UnitState = "OnOrder" | "InStock" | "Rigging" | "Reserved" | "Sold" | "Delivered";
export type PostingSide = "Debit" | "Credit";

export interface JournalLine {
  readonly account_id: number;
  readonly side: PostingSide;
  readonly cents: number; // Nat: non-negative safe integer
}

export interface JournalEntry {
  readonly tenant_id: number;
  readonly idempotency_key: number;
  readonly lines: readonly JournalLine[];
}

export interface CommandContext {
  readonly actor_tenant: number;
  readonly target_tenant: number;
  readonly role: Role;
  readonly risk: ActionRisk;
  readonly human_approved: boolean;
}

const isNat = (n: number): boolean => Number.isSafeInteger(n) && n >= 0;

// Law 1 ----------------------------------------------------------------------
export function sumSide(target: PostingSide, lines: readonly JournalLine[]): bigint {
  let total = 0n;
  for (const l of lines) {
    if (!isNat(l.cents)) throw new RangeError(`cents must be a Nat, got ${l.cents}`);
    if (l.side === target) total += BigInt(l.cents);
  }
  return total;
}

export function isBalanced(entry: JournalEntry): boolean {
  return sumSide("Debit", entry.lines) === sumSide("Credit", entry.lines);
}

/** K-01: non-empty, no zero lines, at least one debit and one credit, and balanced. */
export function wellFormed(entry: JournalEntry): boolean {
  if (entry.lines.length === 0) return false;
  if (entry.lines.some((l) => !isNat(l.cents) || l.cents === 0)) return false;
  if (!entry.lines.some((l) => l.side === "Debit")) return false;
  if (!entry.lines.some((l) => l.side === "Credit")) return false;
  return isBalanced(entry);
}

// Law 2 ----------------------------------------------------------------------
export function reverseLine(line: JournalLine): JournalLine {
  return { ...line, side: line.side === "Debit" ? "Credit" : "Debit" };
}

export function reverseEntry(entry: JournalEntry, newKey: number): JournalEntry {
  return { tenant_id: entry.tenant_id, idempotency_key: newKey, lines: entry.lines.map(reverseLine) };
}

// Law 3 ----------------------------------------------------------------------
export function canTransitionUnit(from: UnitState, to: UnitState, paymentCleared: boolean): boolean {
  switch (`${from}->${to}`) {
    case "OnOrder->InStock":
    case "InStock->Rigging":
    case "InStock->Reserved":
    case "Rigging->InStock":
    case "Rigging->Reserved":
    case "Reserved->InStock":
      return true;
    case "Reserved->Sold":
    case "Sold->Delivered":
      return paymentCleared;
    default:
      return false;
  }
}

// Law 4 ----------------------------------------------------------------------
export function sameTenant(ctx: CommandContext): boolean {
  return ctx.actor_tenant === ctx.target_tenant;
}

// Law 5 ----------------------------------------------------------------------
export function canExecute(ctx: CommandContext): boolean {
  if (!sameTenant(ctx)) return false;
  const { role, risk, human_approved } = ctx;
  switch (role) {
    case "AgentTier1":
      return risk === "Tier1ReadOrDraft";
    case "AgentTier2":
      if (risk === "Tier1ReadOrDraft") return true;
      if (risk === "Tier2ApprovalRequired") return human_approved;
      return false;
    case "Admin":
      return true;
    case "Manager":
      return risk !== "Tier3HardBlocked";
    case "Staff":
      return risk !== "Tier3HardBlocked";
  }
}

export const ROLES: readonly Role[] = ["Admin", "Manager", "Staff", "AgentTier1", "AgentTier2"];
export const RISKS: readonly ActionRisk[] = ["Tier1ReadOrDraft", "Tier2ApprovalRequired", "Tier3HardBlocked"];
export const UNIT_STATES: readonly UnitState[] = ["OnOrder", "InStock", "Rigging", "Reserved", "Sold", "Delivered"];
