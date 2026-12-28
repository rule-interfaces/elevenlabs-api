public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCallingCampaignInformation: Hashable, Sendable, JSON.Coded {
        public var campaignId: String
        public var campaignLeadId: String
        public var coldAttempt: Int64?
        public var conversationType: ElevenLabs.BatchCallingCampaignInformation.ConversationType?

        public init(campaignId: String, campaignLeadId: String, coldAttempt: Int64? = nil, conversationType: ElevenLabs.BatchCallingCampaignInformation.ConversationType? = nil) {
            self.campaignId = campaignId
            self.campaignLeadId = campaignLeadId
            self.coldAttempt = coldAttempt
            self.conversationType = conversationType
        }
    }
}

extension ElevenLabs.BatchCallingCampaignInformation.ConversationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initial": .initial
            case "retry": .retry
            case "callback": .callback
            case "redirect": .redirect
            case "inbound": .inbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initial: "initial"
        case .retry: "retry"
        case .callback: "callback"
        case .redirect: "redirect"
        case .inbound: "inbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BatchCallingCampaignInformation {
    public enum ConversationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case retry
        case callback
        case redirect
        case inbound
        case other(String)
    }
}
