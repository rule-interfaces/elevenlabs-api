public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelRatesResponseModel: Hashable, Sendable, JSON.Coded {
        public var characterCostMultiplier: Double
        public var costDiscountMultiplier: Double?

        public init(characterCostMultiplier: Double, costDiscountMultiplier: Double? = nil) {
            self.characterCostMultiplier = characterCostMultiplier
            self.costDiscountMultiplier = costDiscountMultiplier
        }
    }
}
