#!/usr/bin/env python3
"""DEALER.AI doctrine check (AGENTS.md §4, ADR-0008).

Checks over git-tracked files:
  1. Clean-room: no deny-listed term (compared by SHA-256 of lowercased words
     and adjacent word pairs, so the deny-list itself names nothing).
  2. Immutability: no UPDATE/DELETE/TRUNCATE statements targeting ledger
     tables outside db/tests/ (where they are asserted to fail).
  3. Command catalog: every command named in docs/doctrine/command-catalog.md
     is registered in app/src/commands/catalog.ts, and vice versa.

Usage:
  python3 scripts/doctrine_check.py            # run all checks
  python3 scripts/doctrine_check.py --hash "term"   # print hash to add to denylist
"""
from __future__ import annotations

import hashlib
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DENYLIST = ROOT / "scripts" / "denylist.sha256"
LEDGER_TABLES = (
    "command_log", "journal_entries", "journal_lines", "inventory_movements",
    "consent_events", "domain_events", "audit_log", "unit_cost_layers",
)
TEXT_SUFFIXES = {
    ".md", ".bend", ".sql", ".ts", ".tsx", ".js", ".mjs", ".json", ".py", ".sh",
    ".yml", ".yaml", ".toml", ".txt", ".html", ".css",
}
WORD = re.compile(r"[a-z0-9]+")


def h(term: str) -> str:
    return hashlib.sha256(term.strip().lower().encode()).hexdigest()


def tracked_files() -> list[Path]:
    out = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True)
    files = [ROOT / p for p in out.stdout.decode().split("\0") if p]
    return [f for f in files if f.suffix in TEXT_SUFFIXES or f.name in {"AGENTS.md", "CLAUDE.md"}]


def load_denylist() -> set[str]:
    if not DENYLIST.exists():
        return set()
    return {
        line.split()[0]
        for line in DENYLIST.read_text().splitlines()
        if line.strip() and not line.startswith("#")
    }


def check_clean_room(files: list[Path], deny: set[str]) -> list[str]:
    errors = []
    for f in files:
        if f == DENYLIST:
            continue
        for lineno, line in enumerate(f.read_text(errors="ignore").splitlines(), 1):
            words = WORD.findall(line.lower())
            grams = words + [a + " " + b for a, b in zip(words, words[1:])] + [a + b for a, b in zip(words, words[1:])]
            if any(h(g) in deny for g in grams):
                errors.append(f"{f.relative_to(ROOT)}:{lineno}: deny-listed term (clean-room rule)")
    return errors


def check_immutability(files: list[Path]) -> list[str]:
    tables = "|".join(LEDGER_TABLES)
    pat = re.compile(
        rf"\b(update\s+(?:only\s+)?(?:app\.)?(?:{tables})\b"
        rf"|delete\s+from\s+(?:only\s+)?(?:app\.)?(?:{tables})\b"
        rf"|truncate\s+(?:table\s+)?(?:app\.)?(?:{tables})\b)",
        re.IGNORECASE,
    )
    errors = []
    for f in files:
        rel = f.relative_to(ROOT).as_posix()
        if rel.startswith("db/tests/") or rel.startswith("docs/") or rel == "scripts/doctrine_check.py":
            continue
        for lineno, line in enumerate(f.read_text(errors="ignore").splitlines(), 1):
            if pat.search(line):
                errors.append(f"{rel}:{lineno}: mutation of append-only ledger table")
    return errors


def check_command_catalog() -> list[str]:
    doc = ROOT / "docs" / "doctrine" / "command-catalog.md"
    ts = ROOT / "app" / "src" / "commands" / "catalog.ts"
    if not doc.exists() or not ts.exists():
        return [f"missing {doc.relative_to(ROOT) if not doc.exists() else ts.relative_to(ROOT)}"]
    tier_names = {"1": "Tier1ReadOrDraft", "2": "Tier2ApprovalRequired", "3": "Tier3HardBlocked"}
    doc_cmds: dict[str, str] = {}
    for line in doc.read_text().splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 2 or not re.match(r"^[123]\b", cells[1]):
            continue
        names = [n.strip() for n in re.sub(r"\([^)]*\)", "", cells[0]).split("/")
                 if re.fullmatch(r"[A-Z][A-Za-z0-9]+", n.strip())]
        tiers = [t.strip() for t in re.sub(r"\([^)]*\)", "", cells[1]).split("/")]
        for i, n in enumerate(names):
            t = tiers[i] if i < len(tiers) and tiers[i][:1].isdigit() else tiers[0]
            doc_cmds[n] = tier_names[t[0]]
    ts_cmds = dict(re.findall(r'^\s*([A-Z][A-Za-z0-9]+):\s*\{[^}]*risk:\s*"(\w+)"', ts.read_text(), re.MULTILINE))
    errors = [f"command-catalog.md lists {n} but catalog.ts does not" for n in sorted(doc_cmds.keys() - ts_cmds.keys())]
    errors += [f"catalog.ts registers {n} but command-catalog.md does not" for n in sorted(ts_cmds.keys() - doc_cmds.keys())]
    errors += [f"risk tier mismatch for {n}: doc={doc_cmds[n]} ts={ts_cmds[n]}"
               for n in sorted(doc_cmds.keys() & ts_cmds.keys()) if doc_cmds[n] != ts_cmds[n]]
    return errors


def main(argv: list[str]) -> int:
    if len(argv) >= 2 and argv[0] == "--hash":
        print(h(" ".join(argv[1:])))
        return 0
    files = tracked_files()
    errors = check_clean_room(files, load_denylist()) + check_immutability(files) + check_command_catalog()
    for e in errors:
        print(f"doctrine: {e}", file=sys.stderr)
    if errors:
        print(f"doctrine check FAILED ({len(errors)} issue(s))", file=sys.stderr)
        return 1
    print(f"doctrine check passed ({len(files)} files)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
