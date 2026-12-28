public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolUsageStatsResponseModel: Hashable, Sendable, JSON.Coded {
        public var avgLatencySecs: Double
        public var totalCalls: Int64?

        public init(avgLatencySecs: Double, totalCalls: Int64? = nil) {
            self.avgLatencySecs = avgLatencySecs
            self.totalCalls = totalCalls
        }
    }
}
