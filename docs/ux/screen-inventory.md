# Screen Inventory (starter, D-03b)

Status: draft inventory. Every screen gets a spec before build (D-03).
Columns: ID · Screen · Primary persona · Device/density · CFM (customer-facing
variant) · Print output. Density: **K** keyboard-dense desktop, **T** touch
tablet/phone, **C** customer-facing.

## SHELL — global
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| SH-01 | Sign-in, MFA, device enrollment | all | K/T | – | – |
| SH-02 | PIN/badge user switch (shared terminal) | counter, writers | K/T | – | – |
| SH-03 | Command palette / global search | all | K | – | – |
| SH-04 | Notifications center | all | K/T | – | – |
| SH-05 | **Approval inbox** (agent proposals, overrides) | managers | K/T | – | – |
| SH-06 | Customer 360 timeline | all | K/T | – | – |
| SH-07 | Unit 360 timeline (serial history, ROs, deals, storage) | all | K/T | – | – |
| SH-08 | Store/entity switcher | multi-store users | K | – | – |
| SH-09 | Hardware status (printers, drawer, terminal, scanner) | counter | K | – | – |
| SH-10 | Degraded / offline mode banner and queue viewer | all | K/T | – | – |

## PARTS
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| PA-01 | **Counter invoice / POS** (lookup, lines, price, tax, tender) | counter | K | customer display (lines/totals/signature) | receipt, invoice |
| PA-02 | Part lookup (price book + stock + supersession + interchange) | counter | K | – | – |
| PA-03 | Parked tickets | counter | K | – | – |
| PA-04 | Returns / refunds | counter, manager | K | signature | credit memo |
| PA-05 | Special order create / status / customer notify | counter | K | – | SO label |
| PA-06 | Deposit collect / apply / refund | counter | K | signature | receipt |
| PA-07 | Item master (stocked item) | parts manager | K | – | bin label |
| PA-08 | Price book browser & price-file load history | parts manager | K | – | – |
| PA-09 | Pricing matrices & price levels | parts manager | K | – | – |
| PA-10 | PO pad / suggested orders | parts manager | K | – | – |
| PA-11 | Purchase order detail | parts manager | K | – | PO |
| PA-12 | Receiving (scan-driven; staged receipt from OCR) | receiving clerk | K/T | – | bin & SO labels |
| PA-13 | Vendor invoice match (3-way) | parts manager, AP | K | – | – |
| PA-14 | Cycle count plan & count entry | parts staff | T | – | count sheets |
| PA-15 | Physical inventory freeze/review/post | parts manager | K | – | variance report |
| PA-16 | Transfers between stores | parts manager | K | – | packing list |
| PA-17 | Cores tracking | parts manager | K | – | – |
| PA-18 | Lost sales log | counter | K | – | – |
| PA-19 | EPC transfer staging tray | counter, writer | K | – | – |
| PA-20 | Return-to-vendor / RGA | parts manager | K | – | RTV docs |

## SERVICE
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| SV-01 | Appointment scheduler & capacity board | writer, dispatcher | K | – | – |
| SV-02 | **Drive check-in** (scan, walkaround photos, concerns, authorization) | writer | T | **yes** | RO hard copy, key tag |
| SV-03 | RO workspace (jobs, 3C, labor, parts, sublet, payers) | writer | K | – | RO |
| SV-04 | Estimate builder & menu services | writer | K | yes (presentation) | estimate |
| SV-05 | Remote approval (customer link) | customer | C (own device) | – | – |
| SV-06 | Dispatch board (techs × jobs) | dispatcher/foreman | K | – | job traveler |
| SV-07 | **Tech app**: job list, punch, 3C voice, photos, parts request, inspections | technician | T | – | – |
| SV-08 | Parts request queue (from techs) | counter | K | – | pick ticket |
| SV-09 | QC / test ride checklist | foreman | T | – | – |
| SV-10 | RO invoice & close; pickup | writer, cashier | K/T | yes (review + sign) | invoice |
| SV-11 | Warranty claim builder & pre-audit | warranty admin | K | – | claim packet |
| SV-12 | Warranty claim tracking / remittance reconciliation | warranty admin | K | – | – |
| SV-13 | Parts retention (warranty) | warranty admin | T | – | retention tag |
| SV-14 | Service contract (third-party) claims | warranty admin | K | – | – |
| SV-15 | Pickup & delivery scheduling | dispatcher | K/T | signature | – |
| SV-16 | Tech time & efficiency | service manager | K | – | report |
| SV-17 | Recalls / campaigns lookup | writer | K | – | – |
| SV-18 | Declined work follow-up list | writer | K | – | – |

## UNITS
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| UN-01 | Unit list & filters (aging, floorplan, location) | sales manager | K | – | inventory list |
| UN-02 | Unit detail (identity, costs, layers, photos, holds) | sales manager | K | – | unit tag |
| UN-03 | Unit receive (from OEM; serial verify) | lot/receiving | T | – | window sticker |
| UN-04 | Package builder (hull + engines + trailer) | sales manager | K | – | – |
| UN-05 | Floorplan dashboard (curtailments, SOT countdown) | controller | K | – | statement rec |
| UN-06 | Lot/yard map & location updates | lot staff | T | – | – |
| UN-07 | Appraisal (trade) | sales, manager | T | – | appraisal sheet |
| UN-08 | Recon/PDI internal RO link | service, sales | K | – | – |
| UN-09 | Syndication listing editor & feed status | internet manager | K | – | – |

## SALES & F&I
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| SA-01 | Lead inbox & activity timeline | salesperson | K/T | – | – |
| SA-02 | **Showroom tablet**: customer, DL scan, unit presentation | salesperson | T | **yes** | – |
| SA-03 | Quote / worksheet presentation | salesperson | T | **yes** | quote |
| SA-04 | Desking (manager) with versions & lender programs | sales manager | K | – | worksheet |
| SA-05 | Credit application (customer self-entry) | customer | C | **yes** | – |
| SA-06 | Lender submission & decisions & stips | F&I | K | – | – |
| SA-07 | **F&I menu presentation** | F&I + customer | K + C | **yes** (tabletop) | menu record |
| SA-08 | Compliance gates panel (OFAC, Red Flags, 8300) | F&I | K | – | 8300 form |
| SA-09 | **Signing ceremony** (document set, e-sign, wet-ink fallback) | F&I + customer | K + C | **yes** | packet |
| SA-10 | Delivery checklist & we-owe | delivery coord. | T | **yes** | we-owe |
| SA-11 | Deal recap / posting review | F&I, controller | K | – | recap |
| SA-12 | CIT & funding tracker | controller, F&I | K | – | – |
| SA-13 | Unwind / rehash | manager | K | signature | – |
| SA-14 | Commissions & spiffs | sales manager | K | – | statements |

## STORAGE & RENTALS
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| ST-01 | Storage contract create/renew | office | K/T | **yes** | contract |
| ST-02 | Yard/rack/building map & assignments | yard manager | T | – | – |
| ST-03 | Intake inspection | yard staff | T | signature | intake report |
| ST-04 | Launch / haul-out queue | yard manager | K/T | – | – |
| ST-05 | Storage billing & delinquency | office | K | – | statements |
| RE-01 | Rental calendar & fleet | rental desk | K | – | – |
| RE-02 | Reservation & deposit hold | rental desk | K/T | **yes** | agreement |
| RE-03 | Check-out / check-in with photo diff | rental desk | T | **yes** | – |
| RE-04 | Damage claim | rental manager | K | – | claim |

## E-COMMERCE & SHIPPING
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| EC-01 | Channel orders inbox | e-com staff | K | – | packing slip |
| EC-02 | Pick/pack/ship & label | shipper | K/T | – | 4×6 label |
| EC-03 | Channel listing sync status | e-com manager | K | – | – |
| EC-04 | Marketplace payout reconciliation | accounting | K | – | – |

## ACCOUNTING
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| AC-01 | Chart of accounts & mappings | controller | K | – | – |
| AC-02 | Journal entry (manual, non-control) & reversal | controller | K | – | – |
| AC-03 | GL inquiry & drill-down to source | controller | K | – | – |
| AC-04 | **Schedules** (per control account, aging) | controller | K | – | schedule |
| AC-05 | Periods & close checklist | controller | K | – | – |
| AC-06 | AP bills, approvals, payment runs, check print | AP clerk | K | – | checks, remittance |
| AC-07 | AR accounts, statements, receipts, finance charges | AR clerk | K | – | statements |
| AC-08 | Cash drawers & deposits | office manager | K | – | deposit slip |
| AC-09 | Bank reconciliation | controller | K | – | rec report |
| AC-10 | Card/marketplace clearing reconciliation | controller | K | – | – |
| AC-11 | Sales tax liability & return data | controller | K | – | return worksheet |
| AC-12 | Fixed assets & rental fleet depreciation | controller | K | – | – |
| AC-13 | Financial statements (departmental) & OEM statement export | controller, GM | K | – | statements |
| AC-14 | Consolidation & intercompany | group controller | K | – | – |
| AC-15 | Payroll export / import | payroll admin | K | – | – |
| AC-16 | 1099 | controller | K | – | 1099 forms |
| AC-17 | Reconciliation watchdog dashboard | controller | K | – | – |

## ADMIN, COMPLIANCE, AGENTS, DATA
| ID | Screen | Persona | Density | CFM | Print |
|---|---|---|---|---|---|
| AD-01 | Users, roles, permissions | admin | K | – | – |
| AD-02 | Settings catalog editor (scoped, effective-dated) | admin | K | – | – |
| AD-03 | Stores, entities, departments, tax setup | admin | K | – | – |
| AD-04 | Document templates & form packs | admin | K | – | samples |
| AD-05 | Integrations & connector health | admin | K | – | – |
| AD-06 | Consent ledger viewer & DNC | compliance | K | – | – |
| AD-07 | Access/audit log & incident queries | compliance | K | – | – |
| AD-08 | 8300 filing queue & annual statements | compliance | K | – | forms |
| AD-09 | Agents: registry, policies, budgets, kill switch, metrics | admin | K | – | – |
| AD-10 | Data import (migration) & reconciliation | implementation | K | – | rec report |
| AD-11 | Data export (portability) | admin | K | – | – |
| RP-01 | Reports library & scheduler | all managers | K | – | all reports |
| RP-02 | GM morning brief | GM | K/T | – | – |

## CUSTOMER-OWNED SURFACES
| ID | Screen | Persona | Density |
|---|---|---|---|
| CU-01 | Status page for RO / special order / deal (link) | customer | C |
| CU-02 | Pay link / deposit | customer | C |
| CU-03 | Document vault (copies of signed docs) | customer | C |
| CU-04 | Appointment booking | customer | C |
| CU-05 | Consent preferences / opt-out | customer | C |

Total: ~150 screens. The v1 subset is selected in D-01.
