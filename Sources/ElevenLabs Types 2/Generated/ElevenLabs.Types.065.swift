public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionGroupMembership: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var rank: Int64?

        public init(label: String, rank: Int64? = nil) {
            self.label = label
            self.rank = rank
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionServiceVariant: Hashable, Sendable, JSON.Coded {
        public var durationMinutes: Int64
        public var id: String?
        public var price: Double?
        public var isActive: Bool?

        public init(durationMinutes: Int64, id: String? = nil, price: Double? = nil, isActive: Bool? = nil) {
            self.durationMinutes = durationMinutes
            self.id = id
            self.price = price
            self.isActive = isActive
        }
    }
}
