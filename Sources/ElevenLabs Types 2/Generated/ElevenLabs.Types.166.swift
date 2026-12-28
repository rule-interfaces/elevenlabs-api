public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerInvoiceSummary: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var workspaceName: String
        public var status: ElevenLabs.ResellerInvoiceSummary.Status
        public var amountCents: Int64
        public var currency: String
        public var createdUnix: Int64
        public var workspaceId: String?
        public var paidUnix: Int64?
        public var payUrl: String?
        public var pdfUrl: String?

        public init(
            invoiceId: String,
            workspaceName: String,
            status: ElevenLabs.ResellerInvoiceSummary.Status,
            amountCents: Int64,
            currency: String,
            createdUnix: Int64,
            workspaceId: String? = nil,
            paidUnix: Int64? = nil,
            payUrl: String? = nil,
            pdfUrl: String? = nil
        ) {
            self.invoiceId = invoiceId
            self.workspaceName = workspaceName
            self.status = status
            self.amountCents = amountCents
            self.currency = currency
            self.createdUnix = createdUnix
            self.workspaceId = workspaceId
            self.paidUnix = paidUnix
            self.payUrl = payUrl
            self.pdfUrl = pdfUrl
        }
    }
}

extension ElevenLabs.ResellerInvoiceSummary.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "open": .open
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .open: "open"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResellerInvoiceSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case open
        case void
        case other(String)
    }
}
