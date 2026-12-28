public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerPeriodCounters: Hashable, Sendable, JSON.Coded {
        public var channelPools: [ElevenLabs.ResellerChannelPoolCounter]
        public var creditsUsed: Double?
        public var overageCredits: Double?

        public init(channelPools: [ElevenLabs.ResellerChannelPoolCounter], creditsUsed: Double? = nil, overageCredits: Double? = nil) {
            self.channelPools = channelPools
            self.creditsUsed = creditsUsed
            self.overageCredits = overageCredits
        }
    }
}
