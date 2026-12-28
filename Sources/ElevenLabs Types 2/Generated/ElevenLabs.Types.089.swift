public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var currency: ElevenLabs.Price.Currency

        public init(amount: String, currency: ElevenLabs.Price.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension ElevenLabs.Price.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usd": .usd
            case "eur": .eur
            case "inr": .inr
            case "pln": .pln
            case "gbp": .gbp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "usd"
        case .eur: "eur"
        case .inr: "inr"
        case .pln: "pln"
        case .gbp: "gbp"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.Price {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case eur
        case inr
        case pln
        case gbp
        case other(String)
    }
}
