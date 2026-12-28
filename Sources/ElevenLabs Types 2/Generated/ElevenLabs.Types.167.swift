public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerInvoiceLine: Hashable, Sendable, JSON.Coded {
        public var kind: ElevenLabs.ResellerInvoiceLine.Kind
        public var description: String
        public var amountCents: Int64
        public var periodStartUnix: Int64
        public var periodEndUnix: Int64
        public var quantity: Int64?

        public init(kind: ElevenLabs.ResellerInvoiceLine.Kind, description: String, amountCents: Int64, periodStartUnix: Int64, periodEndUnix: Int64, quantity: Int64? = nil) {
            self.kind = kind
            self.description = description
            self.amountCents = amountCents
            self.periodStartUnix = periodStartUnix
            self.periodEndUnix = periodEndUnix
            self.quantity = quantity
        }
    }
}

extension ElevenLabs.ResellerInvoiceLine.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "telephony": .telephony
            case "overage": .overage
            case "proration": .proration
            case "adjustment": .adjustment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .telephony: "telephony"
        case .overage: "overage"
        case .proration: "proration"
        case .adjustment: "adjustment"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResellerInvoiceLine {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case telephony
        case overage
        case proration
        case adjustment
        case other(String)
    }
}
