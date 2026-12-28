public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRunningTotal: Hashable, Sendable, JSON.Coded {
        public var price: Double?
        public var charge: Int64?
        public var runs: Int64?
        public var pricePerFeature: [String: Double]?
        public var chargePerFeature: [String: Int64]?

        public init(price: Double? = nil, charge: Int64? = nil, runs: Int64? = nil, pricePerFeature: [String: Double]? = nil, chargePerFeature: [String: Int64]? = nil) {
            self.price = price
            self.charge = charge
            self.runs = runs
            self.pricePerFeature = pricePerFeature
            self.chargePerFeature = chargePerFeature
        }
    }
}
