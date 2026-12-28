public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerPeriodTier: Hashable, Sendable, JSON.Coded {
        public var tierId: String
        public var tierName: String
        public var channelPools: [ElevenLabs.ResellerChannelPoolAllowance]
        public var credits: Double?

        public init(tierId: String, tierName: String, channelPools: [ElevenLabs.ResellerChannelPoolAllowance], credits: Double? = nil) {
            self.tierId = tierId
            self.tierName = tierName
            self.channelPools = channelPools
            self.credits = credits
        }
    }
}
