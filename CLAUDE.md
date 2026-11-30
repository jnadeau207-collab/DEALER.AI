# CLAUDE.md

All engineering and governance rules live in [AGENTS.md](AGENTS.md). Read it first; it is binding.

Quick commands:
- `python3 scripts/doctrine_check.py` — clean-room, immutability, command-catalog checks
- `db/tests/run.sh` — apply migrations to a throwaway Postgres and run DB law tests
- `cd app && npm install && npm test` — kernel reference + command envelope tests
- `bend check core/LAWS.bend` — kernel proofs (toolchain not yet pinned; see core/KERNEL_REVIEW.md K-00)
