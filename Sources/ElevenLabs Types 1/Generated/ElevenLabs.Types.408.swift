public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformCategoryUsage: Hashable, Sendable, JSON.Coded {
        public var credits: Int64?
        public var price: Double?
        public var quantity: Double?

        public init(credits: Int64? = nil, price: Double? = nil, quantity: Double? = nil) {
            self.credits = credits
            self.price = price
            self.quantity = quantity
        }
    }
}
