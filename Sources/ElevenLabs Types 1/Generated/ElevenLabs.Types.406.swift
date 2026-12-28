public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMTokensCategoryUsage: Hashable, Sendable, JSON.Coded {
        public var tokens: Int64?
        public var price: Double?

        public init(tokens: Int64? = nil, price: Double? = nil) {
            self.tokens = tokens
            self.price = price
        }
    }
}
