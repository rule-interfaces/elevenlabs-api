public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submit: Submit.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.SubmitCampaignResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns/submit"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var callName: String
        public var agentId: String
        public var recipients: [ElevenLabs.SubmitCampaignRecipient]
        public var channelConfig: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.ChannelConfig
        public var scheduledTimeUnix: Int64?
        public var timezone: String?
        public var branchId: String?
        public var environment: String?
        public var targetConcurrencyLimit: Int64?
        public var idempotencyKey: String?
        public var policy: ElevenLabs.PolicyConfigInput?
        public var variant: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.Variant?

        public init(
            callName: String,
            agentId: String,
            recipients: [ElevenLabs.SubmitCampaignRecipient],
            channelConfig: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.ChannelConfig,
            scheduledTimeUnix: Int64? = nil,
            timezone: String? = nil,
            branchId: String? = nil,
            environment: String? = nil,
            targetConcurrencyLimit: Int64? = nil,
            idempotencyKey: String? = nil,
            policy: ElevenLabs.PolicyConfigInput? = nil,
            variant: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.Variant? = nil
        ) {
            self.callName = callName
            self.agentId = agentId
            self.recipients = recipients
            self.channelConfig = channelConfig
            self.scheduledTimeUnix = scheduledTimeUnix
            self.timezone = timezone
            self.branchId = branchId
            self.environment = environment
            self.targetConcurrencyLimit = targetConcurrencyLimit
            self.idempotencyKey = idempotencyKey
            self.policy = policy
            self.variant = variant
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.Variant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "advanced": .advanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .advanced: "advanced"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.ChannelConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["channel"] == .string("whatsapp") { return .submitWhatsAppChannelConfig(try ElevenLabs.SubmitWhatsAppChannelConfig.coder.parse(json: json)) }
                if json.isObject && json["channel"] == .string("phone") { return .phoneChannelConfigInput(try ElevenLabs.PhoneChannelConfigInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneChannelConfigInput(let value): try ElevenLabs.PhoneChannelConfigInput.coder.json(value)
                case .submitWhatsAppChannelConfig(let value): try ElevenLabs.SubmitWhatsAppChannelConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case advanced
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create {
    public enum ChannelConfig: Hashable, Sendable, JSON.Coded {
        indirect case phoneChannelConfigInput(ElevenLabs.PhoneChannelConfigInput)
        indirect case submitWhatsAppChannelConfig(ElevenLabs.SubmitWhatsAppChannelConfig)
        case other(JSON)
    }
}
