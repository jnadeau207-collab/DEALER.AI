// Command registry — must match docs/doctrine/command-catalog.md exactly
// (names and risk tiers). Enforced by scripts/doctrine_check.py.
import type { ActionRisk } from "../kernel-ref/laws.js";

export type CommandDomain =
  | "Platform" | "Accounting" | "Customers" | "Parts"
  | "Units" | "Service" | "Sales" | "Storage";

export interface CommandSpec {
  readonly domain: CommandDomain;
  readonly risk: ActionRisk;
}

export const COMMAND_CATALOG = {
  CreateTenant: { domain: "Platform", risk: "Tier3HardBlocked" },
  InviteUser: { domain: "Platform", risk: "Tier2ApprovalRequired" },
  AssignRole: { domain: "Platform", risk: "Tier2ApprovalRequired" },
  DisableMFA: { domain: "Platform", risk: "Tier3HardBlocked" },
  RegisterAgent: { domain: "Platform", risk: "Tier2ApprovalRequired" },
  SuspendAgent: { domain: "Platform", risk: "Tier1ReadOrDraft" },
  PostManualJournal: { domain: "Accounting", risk: "Tier2ApprovalRequired" },
  PostControlAccountJournal: { domain: "Accounting", risk: "Tier3HardBlocked" },
  ReverseJournal: { domain: "Accounting", risk: "Tier2ApprovalRequired" },
  OpenPeriod: { domain: "Accounting", risk: "Tier2ApprovalRequired" },
  SoftClosePeriod: { domain: "Accounting", risk: "Tier2ApprovalRequired" },
  ClosePeriod: { domain: "Accounting", risk: "Tier2ApprovalRequired" },
  ReopenClosedPeriod: { domain: "Accounting", risk: "Tier3HardBlocked" },
  PostOpeningBalances: { domain: "Accounting", risk: "Tier3HardBlocked" },
  CreateCustomer: { domain: "Customers", risk: "Tier1ReadOrDraft" },
  UpdateCustomerContact: { domain: "Customers", risk: "Tier1ReadOrDraft" },
  RecordConsentGrant: { domain: "Customers", risk: "Tier2ApprovalRequired" },
  RecordConsentRevocation: { domain: "Customers", risk: "Tier1ReadOrDraft" },
  SendMessage: { domain: "Customers", risk: "Tier1ReadOrDraft" },
  SendMessageWithoutConsent: { domain: "Customers", risk: "Tier3HardBlocked" },
  RevealSensitiveField: { domain: "Customers", risk: "Tier2ApprovalRequired" },
  CreatePartsInvoice: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  AddInvoiceLine: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  PostPartsInvoice: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  OverridePriceBelowMatrix: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  OverridePriceBelowCost: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  CreateSpecialOrder: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  CollectDeposit: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  CreatePurchaseOrder: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  SubmitPurchaseOrder: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  StageReceipt: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  ReceivePurchaseOrder: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  PostVendorInvoice: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  RecordCycleCountLine: { domain: "Parts", risk: "Tier1ReadOrDraft" },
  PostCountVariance: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  TransferStock: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  ImportPriceFile: { domain: "Parts", risk: "Tier2ApprovalRequired" },
  ReceiveUnit: { domain: "Units", risk: "Tier2ApprovalRequired" },
  TransitionUnit: { domain: "Units", risk: "Tier2ApprovalRequired" },
  SetUnitPrice: { domain: "Units", risk: "Tier2ApprovalRequired" },
  ReleaseUnitWithoutFunding: { domain: "Units", risk: "Tier3HardBlocked" },
  RecordFloorplanPayoff: { domain: "Units", risk: "Tier2ApprovalRequired" },
  CreateRO: { domain: "Service", risk: "Tier1ReadOrDraft" },
  AddJob: { domain: "Service", risk: "Tier1ReadOrDraft" },
  DraftThreeC: { domain: "Service", risk: "Tier1ReadOrDraft" },
  AddROLine: { domain: "Service", risk: "Tier2ApprovalRequired" },
  RecordAuthorization: { domain: "Service", risk: "Tier2ApprovalRequired" },
  PunchOn: { domain: "Service", risk: "Tier1ReadOrDraft" },
  PunchOff: { domain: "Service", risk: "Tier1ReadOrDraft" },
  InvoiceRO: { domain: "Service", risk: "Tier2ApprovalRequired" },
  CreateWarrantyClaim: { domain: "Service", risk: "Tier1ReadOrDraft" },
  PreAuditClaim: { domain: "Service", risk: "Tier1ReadOrDraft" },
  SubmitWarrantyClaim: { domain: "Service", risk: "Tier2ApprovalRequired" },
  CreateLead: { domain: "Sales", risk: "Tier1ReadOrDraft" },
  LogActivity: { domain: "Sales", risk: "Tier1ReadOrDraft" },
  CreateDealWorksheet: { domain: "Sales", risk: "Tier1ReadOrDraft" },
  SubmitCreditApplication: { domain: "Sales", risk: "Tier2ApprovalRequired" },
  ContractDeal: { domain: "Sales", risk: "Tier2ApprovalRequired" },
  DeliverDeal: { domain: "Sales", risk: "Tier2ApprovalRequired" },
  PostDeal: { domain: "Sales", risk: "Tier2ApprovalRequired" },
  UnwindDeal: { domain: "Sales", risk: "Tier2ApprovalRequired" },
  MarkupAboveCap: { domain: "Sales", risk: "Tier3HardBlocked" },
  OverrideOFACHit: { domain: "Sales", risk: "Tier3HardBlocked" },
  SuppressForm8300: { domain: "Sales", risk: "Tier3HardBlocked" },
  CreateStorageContract: { domain: "Storage", risk: "Tier1ReadOrDraft" },
  IntakeUnit: { domain: "Storage", risk: "Tier2ApprovalRequired" },
  ReleaseStoredUnit: { domain: "Storage", risk: "Tier2ApprovalRequired" },
  ReleaseStoredUnitUnpaid: { domain: "Storage", risk: "Tier3HardBlocked" },
  ReserveRental: { domain: "Storage", risk: "Tier1ReadOrDraft" },
  CheckOut: { domain: "Storage", risk: "Tier2ApprovalRequired" },
  CheckIn: { domain: "Storage", risk: "Tier2ApprovalRequired" },
  ChargeDamage: { domain: "Storage", risk: "Tier2ApprovalRequired" },
} as const satisfies Record<string, CommandSpec>;

export type CommandType = keyof typeof COMMAND_CATALOG;

/** Fully qualified type used in the command log, e.g. "Parts.PostPartsInvoice". */
export function qualifiedType(t: CommandType): string {
  return `${COMMAND_CATALOG[t].domain}.${t}`;
}
