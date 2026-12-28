public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatermarkDetails: Hashable, Sendable, JSON.Coded {
        public var product: String?
        public var model: String?
        public var generatedAt: String?
        public var uniqueId: String?

        public init(product: String? = nil, model: String? = nil, generatedAt: String? = nil, uniqueId: String? = nil) {
            self.product = product
            self.model = model
            self.generatedAt = generatedAt
            self.uniqueId = uniqueId
        }
    }
}
