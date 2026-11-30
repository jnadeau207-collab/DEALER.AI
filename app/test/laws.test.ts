import { test } from "node:test";
import assert from "node:assert/strict";
import {
  canExecute, canTransitionUnit, isBalanced, reverseEntry, wellFormed,
  RISKS, ROLES, UNIT_STATES,
  type JournalEntry, type JournalLine,
} from "../src/kernel-ref/laws.js";

// Deterministic PRNG so property tests are reproducible.
function rng(seed: number) {
  let s = seed >>> 0;
  return () => ((s = (s * 1664525 + 1013904223) >>> 0) / 2 ** 32);
}

function randomBalancedEntry(r: () => number): JournalEntry {
  const n = 1 + Math.floor(r() * 6);
  const lines: JournalLine[] = [];
  let debit = 0;
  for (let i = 0; i < n; i++) {
    const c = 1 + Math.floor(r() * 1_000_000);
    debit += c;
    lines.push({ account_id: 1000 + Math.floor(r() * 8999), side: "Debit", cents: c });
  }
  // Split the debit total across 1..4 credit lines.
  const k = 1 + Math.floor(r() * 4);
  let remaining = debit;
  for (let i = 0; i < k - 1 && remaining > 1; i++) {
    const c = 1 + Math.floor(r() * (remaining - 1));
    lines.push({ account_id: 4000, side: "Credit", cents: c });
    remaining -= c;
  }
  lines.push({ account_id: 4001, side: "Credit", cents: remaining });
  return { tenant_id: 1, idempotency_key: Math.floor(r() * 1e9), lines };
}

test("Law 1: balanced entries pass, perturbed entries fail (property, 2000 cases)", () => {
  const r = rng(42);
  for (let i = 0; i < 2000; i++) {
    const e = randomBalancedEntry(r);
    assert.ok(isBalanced(e));
    assert.ok(wellFormed(e));
    const [first, ...rest] = e.lines;
    const bumped = { ...e, lines: [{ ...first!, cents: first!.cents + 1 }, ...rest] };
    assert.equal(isBalanced(bumped), false);
  }
});

test("K-01: empty and zero-line entries are balanced under v0 law but not well-formed", () => {
  const empty: JournalEntry = { tenant_id: 1, idempotency_key: 1, lines: [] };
  assert.equal(isBalanced(empty), true, "v0 law mirrors Bend: 0 == 0");
  assert.equal(wellFormed(empty), false);
  const zeros: JournalEntry = {
    tenant_id: 1, idempotency_key: 2,
    lines: [{ account_id: 1, side: "Debit", cents: 0 }, { account_id: 2, side: "Credit", cents: 0 }],
  };
  assert.equal(wellFormed(zeros), false);
  assert.throws(() => isBalanced({ tenant_id: 1, idempotency_key: 3, lines: [{ account_id: 1, side: "Debit", cents: -5 }] }));
});

test("Law 2: reversal preserves balance, tenant, and is an involution on lines (property)", () => {
  const r = rng(7);
  for (let i = 0; i < 2000; i++) {
    const e = randomBalancedEntry(r);
    const rev = reverseEntry(e, 999);
    assert.ok(isBalanced(rev));
    assert.equal(rev.tenant_id, e.tenant_id);
    assert.equal(rev.idempotency_key, 999);
    assert.deepEqual(reverseEntry(rev, e.idempotency_key), e);
  }
});

test("Law 3: unit transition table is exactly as specified", () => {
  const allowed = new Set([
    "OnOrder->InStock", "InStock->Rigging", "InStock->Reserved", "Rigging->InStock",
    "Rigging->Reserved", "Reserved->InStock",
  ]);
  const gated = new Set(["Reserved->Sold", "Sold->Delivered"]);
  for (const from of UNIT_STATES) for (const to of UNIT_STATES) {
    const k = `${from}->${to}`;
    for (const paid of [true, false]) {
      const expected = allowed.has(k) || (gated.has(k) && paid);
      assert.equal(canTransitionUnit(from, to, paid), expected, `${k} paid=${paid}`);
    }
  }
});

test("Law 4/5: exhaustive can_execute table", () => {
  for (const role of ROLES) for (const risk of RISKS) for (const approved of [true, false]) for (const same of [true, false]) {
    const ctx = { actor_tenant: 1, target_tenant: same ? 1 : 2, role, risk, human_approved: approved };
    let expected: boolean;
    if (!same) expected = false;
    else if (role === "AgentTier1") expected = risk === "Tier1ReadOrDraft";
    else if (role === "AgentTier2") expected = risk === "Tier1ReadOrDraft" || (risk === "Tier2ApprovalRequired" && approved);
    else if (role === "Admin") expected = true;
    else expected = risk !== "Tier3HardBlocked";
    assert.equal(canExecute(ctx), expected, JSON.stringify(ctx));
  }
});

test("Proof obligations mirrored: no agent role ever executes Tier 3", () => {
  for (const role of ["AgentTier1", "AgentTier2"] as const) for (const approved of [true, false]) {
    assert.equal(canExecute({ actor_tenant: 5, target_tenant: 5, role, risk: "Tier3HardBlocked", human_approved: approved }), false);
  }
});
