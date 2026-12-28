public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignPolicySnapshot: Hashable, Sendable, JSON.Coded {
        public var timezone: String
        public var retry: ElevenLabs.RetryPolicy
        public var callingPeriods: [ElevenLabs.CallingPeriodPolicy]
        public var dataCollection: ElevenLabs.DataCollectionPolicy
        public var followupContext: ElevenLabs.FollowupContextPolicy
        public var dateOverrides: [ElevenLabs.DateOverridePolicy]?

        public init(
            timezone: String,
            retry: ElevenLabs.RetryPolicy,
            callingPeriods: [ElevenLabs.CallingPeriodPolicy],
            dataCollection: ElevenLabs.DataCollectionPolicy,
            followupContext: ElevenLabs.FollowupContextPolicy,
            dateOverrides: [ElevenLabs.DateOverridePolicy]? = nil
        ) {
            self.timezone = timezone
            self.retry = retry
            self.callingPeriods = callingPeriods
            self.dataCollection = dataCollection
            self.followupContext = followupContext
            self.dateOverrides = dateOverrides
        }
    }
}
