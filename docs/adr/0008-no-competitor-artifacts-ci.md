# ADR-0008 — Clean-room enforcement in CI with a hashed deny-list

Status: Accepted (AGENTS §1, §4.4)

## Context
AGENTS.md forbids competitor names anywhere in the repo, but a plain-text
deny-list would itself put those names in the repo.

## Decision
`scripts/doctrine_check.py` tokenizes tracked text files and compares the
SHA-256 of each lowercased word and adjacent word pair to a list of hashes
in `scripts/denylist.sha256`. Maintainers add a term by appending its hash
(`python3 scripts/doctrine_check.py --hash "term"`). The deny-list
therefore contains no names.
