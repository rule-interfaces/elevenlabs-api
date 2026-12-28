public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountResponseModel: Hashable, Sendable, JSON.Coded {
        public var discountPercentOff: Double?
        public var discountAmountOff: Double?

        public init(discountPercentOff: Double? = nil, discountAmountOff: Double? = nil) {
            self.discountPercentOff = discountPercentOff
            self.discountAmountOff = discountAmountOff
        }
    }
}
