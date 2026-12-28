public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionServicePromotion: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var promotionalPrice: Double
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var id: String?
        public var target: ElevenLabs.ReceptionServicePromotion.Target?
        public var variantId: String?
        public var addOnId: String?
        public var daysOfWeek: [Int64]?
        public var isActive: Bool?

        public init(
            name: String,
            promotionalPrice: Double,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            id: String? = nil,
            target: ElevenLabs.ReceptionServicePromotion.Target? = nil,
            variantId: String? = nil,
            addOnId: String? = nil,
            daysOfWeek: [Int64]? = nil,
            isActive: Bool? = nil
        ) {
            self.name = name
            self.promotionalPrice = promotionalPrice
            self.startDate = startDate
            self.endDate = endDate
            self.id = id
            self.target = target
            self.variantId = variantId
            self.addOnId = addOnId
            self.daysOfWeek = daysOfWeek
            self.isActive = isActive
        }
    }
}

extension ElevenLabs.ReceptionServicePromotion.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "service": .service
            case "add_on": .addOn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .service: "service"
        case .addOn: "add_on"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionServicePromotion {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case addOn
        case other(String)
    }
}
