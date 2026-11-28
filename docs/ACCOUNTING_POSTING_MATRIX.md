# Dealer.AI Accounting Posting Matrix

Framework only; not a final chart of accounts. Each dealer configures mappings by entity, department, location, tax jurisdiction, and inventory method. Accounting owner and qualified advisors approve exact treatment.

## Universal controls
Balanced journals per ledger/currency; bidirectional source links; atomic/idempotent posting; immutable posted entries; compensating corrections; subledger reconciliation; explicit tax/tender/entity/location/department/effective date; period lock enforced server-side; posting rule version retained.

| Event | Typical debit | Typical credit | Reconciliation |
|---|---|---|---|
| Parts sale on account | AR | Parts revenue, sales tax payable | Invoice = AR + tender |
| Parts cost | COGS | Inventory | Cost layers consumed once |
| Cash/card sale | Cash/processor clearing | Revenue, tax payable | Tender batch to invoice/settlement |
| Customer deposit | Cash/clearing | Deposit liability | Liability to unapplied deposit |
| Deposit application | Deposit liability | AR/settlement clearing | Applied <= available |
| PO receipt | Inventory/expense/landed cost | Received-not-invoiced/AP accrual | Receipt qty/value to PO |
| Vendor invoice match | Receipt accrual, tax/expense adjustment | AP | PO/receipt/invoice match |
| Vendor payment | AP | Cash/bank | Payment batch to bank |
| Vendor credit | AP/inventory/expense adjustment | Inventory/expense/credit clearing | Credit memo to supplier/stock |
| Inventory shortage | Shrink expense | Inventory | Approved count variance |
| Inventory overage | Inventory | Gain/variance | Approved count variance |
| Unit acquisition | Unit inventory/freight/setup | AP/cash/trade clearing | Cost stack to invoice/trade |
| Unit sale | AR/cash/finance receivable | Unit revenue/fees/tax | Deal recap to funding/tender |
| Unit cost | Unit COGS | Unit inventory | Cost components consumed once |
| Trade acquisition | Used-unit inventory | Trade allowance/deal clearing | Appraisal to deal worksheet |
| Service parts issue | Service WIP/job cost | Parts inventory | RO/job to stock movement |
| Service labor accrual | Labor cost/WIP | Payroll/labor clearing | Technician time to payroll |
| Service invoice | AR/cash | Labor/parts/sublet revenue, fees/tax | RO total to invoice |
| Warranty claim | Warranty receivable | Recovery/contra-cost | Claim lines and evidence |
| Warranty payment | Cash/bank | Warranty receivable | Remittance to settlement |
| Rental invoice | AR/cash | Rental revenue/tax | Agreement/time/charges |
| Rental deposit | Cash/clearing | Rental deposit liability | Deposit to agreement |
| Payroll | Wage/tax/benefit expense | Payroll liabilities/cash | Provider register to GL |
| Bank fee | Bank fee expense | Cash/bank | Statement to GL |
| Cash over/short | Cash/bank or over-short expense | Drawer clearing | Drawer close to tenders |
| Refund | Returns/allowances and tax reversal | Cash/processor clearing or AR | Original invoice/refundable tender |
| Rebate accrual | Receivable | Incentive income/cost reduction | Program and eligible units |
| Rebate receipt | Cash/bank | Receivable | Remittance to accrual |

## Required subledgers
AP; AR; inventory quantity/value by part/unit/location/cost layer; customer/rental deposits; cash drawers/tenders/processor clearing; fixed assets; payroll liabilities; taxes; floorplan liabilities/payoffs where applicable.

## Posting lifecycle
Validate source → preview journal and account resolution → evaluate approval → atomically persist source/journal/outbox → return journal ID/rule version/reconciliation keys → reconcile source/subledger/GL/provider → assign and resolve exceptions through explicit correction.

## Acceptance
Trial balance balances; AP/AR aging ties to controls; inventory valuation ties to inventory controls; deposit liability ties to unapplied deposits; drawer close ties to cash/tenders; processor clearing ties to provider/bank; warranty/rebate receivables tie to claims; retries never duplicate; reversals retain original links; accounting owner signs off every rule.
