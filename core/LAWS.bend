# DEALER.AI — Core Domain Laws (Bend 2)
# Formal invariants for double-entry accounting, serialized unit lifecycles,
# tenant isolation, and governed agent execution.

# ============================================================================
# 1. CORE DOMAIN TYPES
# ============================================================================

type Role:
  case Admin
  case Manager
  case Staff
  case AgentTier1  # Read, classify, draft, notify
  case AgentTier2  # Propose consequential command (requires human approval)

type ActionRisk:
  case Tier1ReadOrDraft
  case Tier2ApprovalRequired
  case Tier3HardBlocked      # Manual GL override, consent bypass, unpaid release

type UnitState:
  case OnOrder
  case InStock
  case Rigging
  case Reserved
  case Sold
  case Delivered

type PostingSide:
  case Debit
  case Credit

type JournalLine:
  case Line(account_id: Nat, side: PostingSide, cents: Nat)

type JournalEntry:
  case Entry(
    tenant_id: Nat,
    idempotency_key: Nat,
    lines: List(JournalLine)
  )

type CommandContext:
  case Ctx(
    actor_tenant: Nat,
    target_tenant: Nat,
    role: Role,
    risk: ActionRisk,
    human_approved: Bool
  )

# ============================================================================
# 2. DOUBLE-ENTRY ACCOUNTING INVARIANTS
# ============================================================================

def sum_side(target: PostingSide, lines: List(JournalLine)) -> Nat:
  match lines:
    case List.Nil:
      0
    case List.Cons(head, tail):
      match head:
        case JournalLine.Line(_, side, cents):
          match target, side:
            case PostingSide.Debit, PostingSide.Debit:
              cents + sum_side(target, tail)
            case PostingSide.Credit, PostingSide.Credit:
              cents + sum_side(target, tail)
            case _, _:
              sum_side(target, tail)

def is_balanced(entry: JournalEntry) -> Bool:
  match entry:
    case JournalEntry.Entry(_, _, lines):
      sum_side(PostingSide.Debit, lines) == sum_side(PostingSide.Credit, lines)

# Law 1: A journal entry may only be posted if total debits equal total credits.
type ValidJournal(entry: JournalEntry):
  case Balanced(proof: is_balanced(entry) == Bool.True)

# Law 2: Posted journals are immutable; corrections must be explicit reversals.
def reverse_line(line: JournalLine) -> JournalLine:
  match line:
    case JournalLine.Line(acct, PostingSide.Debit, cents):
      JournalLine.Line(acct, PostingSide.Credit, cents)
    case JournalLine.Line(acct, PostingSide.Credit, cents):
      JournalLine.Line(acct, PostingSide.Debit, cents)

def reverse_lines(lines: List(JournalLine)) -> List(JournalLine):
  match lines:
    case List.Nil:
      List.Nil
    case List.Cons(head, tail):
      List.Cons(reverse_line(head), reverse_lines(tail))

def reverse_entry(entry: JournalEntry, new_key: Nat) -> JournalEntry:
  match entry:
    case JournalEntry.Entry(tenant, _, lines):
      JournalEntry.Entry(tenant, new_key, reverse_lines(lines))

# ============================================================================
# 3. SERIALIZED UNIT STATE MACHINE
# ============================================================================

# Law 3: Serialized units cannot skip lifecycle gates.
# Delivery requires Sold status AND verified payment/lien clearance.
def can_transition_unit(
  from: UnitState,
  to: UnitState,
  payment_cleared: Bool
) -> Bool:
  match from, to:
    case UnitState.OnOrder, UnitState.InStock:
      Bool.True
    case UnitState.InStock, UnitState.Rigging:
      Bool.True
    case UnitState.InStock, UnitState.Reserved:
      Bool.True
    case UnitState.Rigging, UnitState.InStock:
      Bool.True
    case UnitState.Rigging, UnitState.Reserved:
      Bool.True
    case UnitState.Reserved, UnitState.InStock:
      Bool.True
    case UnitState.Reserved, UnitState.Sold:
      payment_cleared
    case UnitState.Sold, UnitState.Delivered:
      payment_cleared
    case _, _:
      Bool.False

# ============================================================================
# 4. TENANT ISOLATION & AGENT GOVERNANCE
# ============================================================================

# Law 4: Hard tenant isolation across all APIs, jobs, and agents.
def same_tenant(ctx: CommandContext) -> Bool:
  match ctx:
    case CommandContext.Ctx(actor_t, target_t, _, _, _):
      actor_t == target_t

# Law 5: Agents cannot bypass permissions or silently commit high-risk actions.
def can_execute(ctx: CommandContext) -> Bool:
  match same_tenant(ctx):
    case Bool.False:
      Bool.False
    case Bool.True:
      match ctx:
        case CommandContext.Ctx(_, _, role, risk, approved):
          match role, risk:
            # Tier 3 is hard-blocked for all autonomous/proposed agent roles
            case Role.AgentTier1, ActionRisk.Tier3HardBlocked:
              Bool.False
            case Role.AgentTier2, ActionRisk.Tier3HardBlocked:
              Bool.False
            # Tier 1 agents may only execute Tier 1 actions
            case Role.AgentTier1, ActionRisk.Tier1ReadOrDraft:
              Bool.True
            case Role.AgentTier1, ActionRisk.Tier2ApprovalRequired:
              Bool.False
            # Tier 2 agents require explicit human approval for Tier 2 actions
            case Role.AgentTier2, ActionRisk.Tier1ReadOrDraft:
              Bool.True
            case Role.AgentTier2, ActionRisk.Tier2ApprovalRequired:
              approved
            # Human roles
            case Role.Admin, _:
              Bool.True
            case Role.Manager, ActionRisk.Tier3HardBlocked:
              Bool.False
            case Role.Manager, _:
              Bool.True
            case Role.Staff, ActionRisk.Tier1ReadOrDraft:
              Bool.True
            case Role.Staff, ActionRisk.Tier2ApprovalRequired:
              Bool.True
            case Role.Staff, ActionRisk.Tier3HardBlocked:
              Bool.False

# Proof obligation: No AgentTier1 or AgentTier2 can ever execute Tier3HardBlocked.
def law_agent1_no_tier3(t: Nat, approved: Bool)
  -> can_execute(CommandContext.Ctx(t, t, Role.AgentTier1, ActionRisk.Tier3HardBlocked, approved)) == Bool.False:
  # Fill with `finally` / `rewrite` per local Bend 2 proof syntax
  ...

def law_agent2_no_tier3(t: Nat, approved: Bool)
  -> can_execute(CommandContext.Ctx(t, t, Role.AgentTier2, ActionRisk.Tier3HardBlocked, approved)) == Bool.False:
  ...
