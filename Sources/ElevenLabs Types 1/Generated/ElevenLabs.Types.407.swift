public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumericDistributionAggregate: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var sum: Double?
        public var min: Double?
        public var max: Double?

        public init(count: Int64? = nil, sum: Double? = nil, min: Double? = nil, max: Double? = nil) {
            self.count = count
            self.sum = sum
            self.min = min
            self.max = max
        }
    }
}
