public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricRecord: Hashable, Sendable, JSON.Coded {
        public var elapsedTime: Double

        public init(elapsedTime: Double) {
            self.elapsedTime = elapsedTime
        }
    }
}
