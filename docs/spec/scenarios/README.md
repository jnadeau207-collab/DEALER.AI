# Golden Scenarios

Executable, SME-authored examples that define correct behavior independently
of the implementation (AGENT_BUILD_PROTOCOL P-3). **Frozen once signed:**
implementing agents may not edit them.

## Format (YAML)

```yaml
id: SCN-PARTS-001
title: short name
requirements: [REQ-PARTS-001, ...]
status: draft | signed
signed_by: role / date
given:            # starting state built from synthetic fixtures
  tenant: fixture name
  settings: { key: value }
  items: [...]
  stock: [...]
  customers: [...]
when:             # ordered commands as an actor would issue them
  - command: CommandName
    actor: { role: Staff }
    payload: { ... }
then:
  result: ok | rejected(<code>)
  state: { ... }                     # aggregate states / quantities
  inventory_movements: [ ... ]
  journal:                           # exact lines; order-insensitive
    - { account: 1010, dept: null, side: Debit,  cents: 10700, control: null }
  documents: [ { template: ..., fields: { ... } } ]
  messages: [ ... ]                  # outbound, with consent class
  events: [ ... ]
forbidden:        # outcomes that must NOT happen
  - description
```

The scenario runner (Tranche 1 engineering task) loads `given` through the
same commands the product uses, executes `when`, and compares `then`
exactly. Money in integer cents.
