public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerTierEconomics: Hashable, Sendable, JSON.Coded {
        public var monthlyPriceUsd: Double
        public var includedMinutesPerMonth: Double
        public var maxPhoneNumbers: Int64
        public var concurrentCalls: Int64
        public var maxActiveLocations: Int64
        public var maxCustomerFacingAgents: Int64
        public var maxTeamMembers: Int64
        public var assistantDailyMessages: Int64
        public var annualPriceUsd: Double?
        public var channelPools: [ElevenLabs.ChannelPool]?
        public var overagePricePerMinuteUsd: Double?

        public init(
            monthlyPriceUsd: Double,
            includedMinutesPerMonth: Double,
            maxPhoneNumbers: Int64,
            concurrentCalls: Int64,
            maxActiveLocations: Int64,
            maxCustomerFacingAgents: Int64,
            maxTeamMembers: Int64,
            assistantDailyMessages: Int64,
            annualPriceUsd: Double? = nil,
            channelPools: [ElevenLabs.ChannelPool]? = nil,
            overagePricePerMinuteUsd: Double? = nil
        ) {
            self.monthlyPriceUsd = monthlyPriceUsd
            self.includedMinutesPerMonth = includedMinutesPerMonth
            self.maxPhoneNumbers = maxPhoneNumbers
            self.concurrentCalls = concurrentCalls
            self.maxActiveLocations = maxActiveLocations
            self.maxCustomerFacingAgents = maxCustomerFacingAgents
            self.maxTeamMembers = maxTeamMembers
            self.assistantDailyMessages = assistantDailyMessages
            self.annualPriceUsd = annualPriceUsd
            self.channelPools = channelPools
            self.overagePricePerMinuteUsd = overagePricePerMinuteUsd
        }
    }
}
