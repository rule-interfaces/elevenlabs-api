public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentPolicyOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var retry: ElevenLabs.RetryPolicy?
        public var callingPeriods: [ElevenLabs.CallingPeriod]?
        public var dateOverrides: [ElevenLabs.DateOverride]?
        public var dataCollection: ElevenLabs.DataCollectionConfig?
        public var followupContext: ElevenLabs.FollowupContextPolicy?

        public init(
            timezone: String? = nil,
            retry: ElevenLabs.RetryPolicy? = nil,
            callingPeriods: [ElevenLabs.CallingPeriod]? = nil,
            dateOverrides: [ElevenLabs.DateOverride]? = nil,
            dataCollection: ElevenLabs.DataCollectionConfig? = nil,
            followupContext: ElevenLabs.FollowupContextPolicy? = nil
        ) {
            self.timezone = timezone
            self.retry = retry
            self.callingPeriods = callingPeriods
            self.dateOverrides = dateOverrides
            self.dataCollection = dataCollection
            self.followupContext = followupContext
        }
    }
}
