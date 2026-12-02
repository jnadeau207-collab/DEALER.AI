# DEALER.AI

An agent-native dealership management system for specialty dealers —
powersports, marine, outdoor power equipment, trailers, golf carts and
independent used units — where parts, serialized units, service, F&I,
accounting, rentals, storage and e-commerce run on one provably correct
ledger.

**Status:** Phase D — Platform Definition. Feature build is blocked until the Definition Gate passes; see [`docs/plan/READINESS_AUDIT.md`](docs/plan/READINESS_AUDIT.md).

## Principles
Read [`AGENTS.md`](AGENTS.md) before contributing. In short: clean-room only;
correctness first; append-only ledgers; typed idempotent commands; hard
tenant isolation; agents on the same governed command bus as humans;
replayable integrations; portability; proof over screens.

## Layout
```
AGENTS.md              governance (binding)
core/                  Bend 2 kernel laws, contract, review
app/                   TypeScript shell (kernel reference impl, command envelope)
db/migrations/         PostgreSQL schema (RLS, append-only, balance triggers)
db/tests/              DB law tests (throwaway cluster)
scripts/               doctrine CI checks
docs/                  doctrine, architecture, ADRs, plan, research, strategy
```

## Verify
```
python3 scripts/doctrine_check.py
db/tests/run.sh
(cd app && npm install && npm test)
```

## License
Proprietary — all rights reserved (pending decision).
