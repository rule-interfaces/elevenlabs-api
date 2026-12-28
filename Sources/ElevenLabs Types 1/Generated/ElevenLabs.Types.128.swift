public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoSyncInfo: Hashable, Sendable, JSON.Coded {
        public var minimumFrequencyDays: Int64?
        public var autoRemove: Bool?
        public var consecFailures: Int64?
        public var nextRefreshBy: Int64?

        public init(minimumFrequencyDays: Int64? = nil, autoRemove: Bool? = nil, consecFailures: Int64? = nil, nextRefreshBy: Int64? = nil) {
            self.minimumFrequencyDays = minimumFrequencyDays
            self.autoRemove = autoRemove
            self.consecFailures = consecFailures
            self.nextRefreshBy = nextRefreshBy
        }
    }
}
