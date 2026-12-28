public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingMonitorConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var threshold: Double?
        public var relativeIncreaseThreshold: Double?
        public var minFailureCount: Int64?
        public var minHistoryBucketCount: Int64?
        public var minSampleCount: Int64?
        public var suspectTriggerThreshold: Int64?
        public var autoResolveAfterInactiveMinutes: Int64?

        public init(
            enabled: Bool? = nil,
            threshold: Double? = nil,
            relativeIncreaseThreshold: Double? = nil,
            minFailureCount: Int64? = nil,
            minHistoryBucketCount: Int64? = nil,
            minSampleCount: Int64? = nil,
            suspectTriggerThreshold: Int64? = nil,
            autoResolveAfterInactiveMinutes: Int64? = nil
        ) {
            self.enabled = enabled
            self.threshold = threshold
            self.relativeIncreaseThreshold = relativeIncreaseThreshold
            self.minFailureCount = minFailureCount
            self.minHistoryBucketCount = minHistoryBucketCount
            self.minSampleCount = minSampleCount
            self.suspectTriggerThreshold = suspectTriggerThreshold
            self.autoResolveAfterInactiveMinutes = autoResolveAfterInactiveMinutes
        }
    }
}
