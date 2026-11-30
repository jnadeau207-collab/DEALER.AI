# D-CMD — Command Catalog

Status: **normative** (initial). Every consequential operation is a typed
command (AGENTS rule 3). This catalog is the registry; the TypeScript
envelope is `app/src/commands/envelope.ts`. CI rejects a command type that
is not listed here with a risk tier.

## Command envelope (all commands)

| Field | Type | Notes |
|---|---|---|
| `command_id` | UUIDv7 | unique per attempt |
| `command_type` | string | from this catalog |
| `tenant_id` | UUID | must equal the authenticated principal's tenant |
| `idempotency_key` | string (≤ 128) | unique per (tenant, command_type); replay returns the original result |
| `risk` | `Tier1ReadOrDraft` \| `Tier2ApprovalRequired` \| `Tier3HardBlocked` | fixed per type; envelope value must match catalog |
| `actor` | `{ kind: human\|agent, principal_id, role }` | |
| `approval` | `{ approver_id, approved_at, payload_hash }?` | required for agent Tier 2 |
| `expected_version` | int? | optimistic concurrency on target aggregate |
| `issued_at` | timestamp | |
| `payload` | typed per command | |

## Catalog (Tranche 0–2 scope; extended per tranche)

### Platform / identity
| Command | Tier | Kernel check |
|---|---|---|
| CreateTenant | 3 (platform ops only) | — |
| InviteUser / AssignRole | 2 | can_execute |
| DisableMFA | 3 | blocked |
| RegisterAgent / SuspendAgent | 2 / 1 | can_execute |

### Accounting
| Command | Tier |
|---|---|
| PostManualJournal | 2 |
| PostControlAccountJournal | 3 |
| ReverseJournal | 2 |
| OpenPeriod / SoftClosePeriod / ClosePeriod | 2 / 2 / 2 |
| ReopenClosedPeriod | 3 |
| PostOpeningBalances (migration) | 3 (migration role) |

### Customers & consent
| Command | Tier |
|---|---|
| CreateCustomer / UpdateCustomerContact | 1 |
| RecordConsentGrant (with evidence) | 2 (agents may stage only) |
| RecordConsentRevocation | 1 (always allowed; revocations are never blocked) |
| SendMessage (consent-verified) | 1 |
| SendMessageWithoutConsent | 3 |
| RevealSensitiveField | 2 (logged, purpose required) |

### Parts
| Command | Tier |
|---|---|
| CreatePartsInvoice (draft) / AddInvoiceLine | 1 |
| PostPartsInvoice (tender) | 2 |
| OverridePriceBelowMatrix | 2 |
| OverridePriceBelowCost | 2 (Manager for humans) |
| CreateSpecialOrder / CollectDeposit | 1 / 2 |
| CreatePurchaseOrder (draft) | 1 |
| SubmitPurchaseOrder | 2 |
| StageReceipt | 1 |
| ReceivePurchaseOrder | 2 |
| PostVendorInvoice | 2 |
| RecordCycleCountLine | 1 |
| PostCountVariance | 2 |
| TransferStock | 2 |
| ImportPriceFile (activate) | 2 |

### Units
| Command | Tier |
|---|---|
| ReceiveUnit | 2 |
| TransitionUnit | 2 (guards by kernel Law 3) |
| SetUnitPrice | 2 |
| ReleaseUnitWithoutFunding | 3 |
| RecordFloorplanPayoff | 2 |

### Service
| Command | Tier |
|---|---|
| CreateRO / AddJob / DraftThreeC | 1 |
| AddROLine | 2 for agents / 1 for staff within authorization |
| RecordAuthorization (customer signature) | 2 |
| PunchOn / PunchOff | 1 |
| InvoiceRO | 2 |
| CreateWarrantyClaim / PreAuditClaim | 1 |
| SubmitWarrantyClaim | 2 |

### Sales
| Command | Tier |
|---|---|
| CreateLead / LogActivity | 1 |
| CreateDealWorksheet | 1 |
| SubmitCreditApplication | 2 |
| ContractDeal | 2 |
| DeliverDeal | 2 |
| PostDeal | 2 |
| UnwindDeal | 2 (Manager) |
| MarkupAboveCap | 3 |
| OverrideOFACHit | 3 |
| SuppressForm8300 | 3 |

### Storage / rentals
| Command | Tier |
|---|---|
| CreateStorageContract / IntakeUnit | 1 / 2 |
| ReleaseStoredUnit (paid) | 2 |
| ReleaseStoredUnitUnpaid | 3 |
| ReserveRental / CheckOut / CheckIn | 1 / 2 / 2 |
| ChargeDamage | 2 |
