# D-COA — Default Chart of Accounts

Status: **normative**. The default template seeded for every new entity.
Tenants may add accounts and rename display names; they may not change the
`kind`, `normal_side` or `control` flag of a seeded account after first
posting. Account numbers are 4 digits; departmental revenue/COGS/expense
lines carry a department dimension (`dept`) rather than separate numbers.

Departments: `01` New Units · `02` Used Units · `03` F&I · `04` Parts &
Accessories · `05` Service · `06` Rentals/Storage · `09` Admin/Overhead.

Legend: **C** = control account (postable only by its subledger commands;
manual journal entries are Tier 3 hard-blocked).

## Assets (normal debit)

| # | Name | C | Subledger |
|---|---|---|---|
| 1000 | Operating Checking | | bank rec |
| 1005 | Payroll Checking | | |
| 1010 | Cash / Undeposited Funds | | drawer sessions |
| 1012 | Card Clearing | | processor batches |
| 1015 | Marketplace Clearing | | channel payouts |
| 1020 | Petty Cash | | |
| 1100 | Accounts Receivable — Customers | C | AR open items |
| 1120 | Contracts in Transit | C | deal × lender |
| 1125 | Finance Reserve Receivable | C | deal × lender |
| 1130 | Warranty Receivable — OEM | C | warranty claims |
| 1135 | Service Contract Claims Receivable | C | ESC claims |
| 1140 | Vendor / OEM Receivables (rebates, holdback, incentives, co-op) | C | program claims |
| 1145 | Core Receivable — Vendor | C | cores |
| 1200 | New Unit Inventory | C | unit cost layers |
| 1250 | Used Unit Inventory | C | unit cost layers |
| 1300 | Parts & Accessories Inventory | C | inventory movements |
| 1350 | Work in Process — Service | C | open RO labor/sublet |
| 1400 | Prepaid Expenses | | |
| 1600 | Rental Fleet (cost) | C | fleet assets |
| 1610 | Rental Fleet — Accumulated Depreciation (contra) | C | fleet assets |
| 1700 | Fixed Assets (cost) | | asset register |
| 1710 | Accumulated Depreciation (contra) | | asset register |
| 1900 | Due From Affiliated Entities | C | inter-entity |

## Liabilities (normal credit)

| # | Name | C | Subledger |
|---|---|---|---|
| 2000 | Accounts Payable — Vendors | C | AP bills |
| 2050 | Trade-in Lien Payoff Payable | C | deal × trade |
| 2100 | Uninvoiced Receipts (Accrued AP) | C | PO receipts |
| 2150 | Accrued Payroll & Commissions | | payroll periods |
| 2200 | Sales Tax Payable | C | jurisdiction × period |
| 2210 | Title, Registration & Govt Fees Payable | C | deal fees |
| 2220 | Environmental / Disposal Fees Payable | | |
| 2300 | Customer Deposits | C | deposits |
| 2310 | Core Deposits Payable — Customers | C | cores |
| 2320 | Gift Cards & Store Credit | C | cards |
| 2350 | Deferred Revenue (storage, prepaid maintenance) | C | contracts |
| 2400 | F&I Products Payable | C | provider × contract |
| 2450 | F&I Chargeback Reserve | | |
| 2500 | Floorplan Payable | C | lender × unit |
| 2600 | Notes Payable / Lines of Credit | | |
| 2900 | Due To Affiliated Entities | C | inter-entity |

## Equity (normal credit)

| # | Name |
|---|---|
| 3000 | Owner's Capital / Common Stock |
| 3100 | Distributions / Dividends (contra) |
| 3900 | Retained Earnings |
| 3999 | Opening Balance Equity (migration only; must be zero after cutover review) |

## Revenue (normal credit, departmentalized)

| # | Name | Typical dept |
|---|---|---|
| 4100 | Sales — New Units | 01 |
| 4150 | Sales — Used Units | 02 |
| 4160 | Trade Over/Under-Allowance (contra-revenue) | 01/02 |
| 4300 | F&I Product Income | 03 |
| 4310 | Finance Reserve Income | 03 |
| 4320 | F&I Chargebacks (contra) | 03 |
| 4400 | Sales — Parts & Accessories (counter/web) | 04 |
| 4410 | Sales — Parts (service, customer pay) | 04 |
| 4420 | Sales — Parts (warranty) | 04 |
| 4500 | Sales — Labor (customer pay) | 05 |
| 4520 | Sales — Warranty Labor | 05 |
| 4530 | Sales — Service Contract Labor | 05 |
| 4540 | Sales — Sublet | 05 |
| 4560 | Shop Supplies & Fees Income | 05 |
| 4600 | Rental Income | 06 |
| 4650 | Storage Income | 06 |
| 4700 | Shipping & Handling Income | 04 |
| 4800 | Doc Fee Income | 01/02 |
| 4900 | Other Income (incentives, interest assistance) | 09 |

## Cost of sales (normal debit, departmentalized)

| # | Name |
|---|---|
| 5100 | COGS — New Units |
| 5150 | COGS — Used Units |
| 5300 | COGS — F&I (where product cost not netted) |
| 5400 | COGS — Parts & Accessories |
| 5410 | COGS — Parts (service) |
| 5420 | COGS — Parts (warranty) |
| 5450 | COGS — Sublet |
| 5480 | Inventory Adjustments / Shrink |
| 5490 | Purchase Price & Freight Variance |
| 5500 | COGS — Labor (tech cost of sold hours) |
| 5520 | COGS — Warranty Labor |
| 5600 | COGS — Rentals (direct) |

## Expenses (normal debit, departmentalized)

| # | Name |
|---|---|
| 6100 | Salaries & Wages |
| 6150 | Commissions |
| 6200 | Payroll Taxes & Benefits |
| 6300 | Advertising & Marketing |
| 6350 | Policy / Goodwill Adjustments |
| 6360 | Warranty Write-offs (short-pay) |
| 6400 | Floorplan Interest |
| 6450 | Bank & Card Processing Fees |
| 6500 | Shop Supplies & Small Tools |
| 6510 | Technician Labor Applied (contra-expense; internal ROs) |
| 6600 | Rent / Occupancy |
| 6700 | Utilities |
| 6800 | Depreciation |
| 6850 | Insurance |
| 6900 | Professional Fees |
| 6950 | Cash Over/Short |
| 6960 | Bad Debt |
| 6990 | Rounding (must be immaterial; watchdog alerts above threshold) |

## Rules

1. Every posting line carries `(entity, store, dept?)`; `dept` required for
   4xxx–6xxx.
2. Control accounts accept lines only from commands registered as that
   subledger's owner (enforced in kernel + DB trigger).
3. 3999 Opening Balance Equity may only be posted by migration commands.
4. External statement formats (OEM financial statements) are produced via
   a mapping table from this COA; we never adopt an external COA as our
   internal model.
