public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionAddOn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var description: String?
        public var addDurationMinutes: Int64?
        public var addPrice: Double?

        public init(name: String, id: String? = nil, description: String? = nil, addDurationMinutes: Int64? = nil, addPrice: Double? = nil) {
            self.name = name
            self.id = id
            self.description = description
            self.addDurationMinutes = addDurationMinutes
            self.addPrice = addPrice
        }
    }
}
