public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponse: Hashable, Sendable, JSON.Coded {
        public var campaignId: String
        public var callName: String
        public var agentId: String
        public var channelConfig: ElevenLabs.CampaignResponse.ChannelConfig
        public var status: ElevenLabs.CampaignResponse.Status
        public var policy: ElevenLabs.CampaignPolicySnapshot
        public var variant: ElevenLabs.CampaignResponse.Variant
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var channel: ElevenLabs.CampaignResponse.Channel
        public var mode: ElevenLabs.CampaignResponse.Mode
        public var counts: ElevenLabs.CampaignSummaryCounts
        public var agentName: String
        public var source: ElevenLabs.CampaignResponse.Source?
        public var scheduledTimeUnix: Int64?
        public var branchId: String?
        public var environment: String?
        public var targetConcurrencyLimit: Int64?

        public init(
            campaignId: String,
            callName: String,
            agentId: String,
            channelConfig: ElevenLabs.CampaignResponse.ChannelConfig,
            status: ElevenLabs.CampaignResponse.Status,
            policy: ElevenLabs.CampaignPolicySnapshot,
            variant: ElevenLabs.CampaignResponse.Variant,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            channel: ElevenLabs.CampaignResponse.Channel,
            mode: ElevenLabs.CampaignResponse.Mode,
            counts: ElevenLabs.CampaignSummaryCounts,
            agentName: String,
            source: ElevenLabs.CampaignResponse.Source? = nil,
            scheduledTimeUnix: Int64? = nil,
            branchId: String? = nil,
            environment: String? = nil,
            targetConcurrencyLimit: Int64? = nil
        ) {
            self.campaignId = campaignId
            self.callName = callName
            self.agentId = agentId
            self.channelConfig = channelConfig
            self.status = status
            self.policy = policy
            self.variant = variant
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.channel = channel
            self.mode = mode
            self.counts = counts
            self.agentName = agentName
            self.source = source
            self.scheduledTimeUnix = scheduledTimeUnix
            self.branchId = branchId
            self.environment = environment
            self.targetConcurrencyLimit = targetConcurrencyLimit
        }
    }
}

extension ElevenLabs.CampaignResponse.ChannelConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["channel"] == .string("whatsapp") { return .whatsAppChannelConfig(try ElevenLabs.WhatsAppChannelConfig.coder.parse(json: json)) }
                if json.isObject && json["channel"] == .string("phone") { return .phoneChannelConfigOutput(try ElevenLabs.PhoneChannelConfigOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneChannelConfigOutput(let value): try ElevenLabs.PhoneChannelConfigOutput.coder.json(value)
                case .whatsAppChannelConfig(let value): try ElevenLabs.WhatsAppChannelConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.CampaignResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "paused": .paused
            case "stopping": .stopping
            case "stopped": .stopped
            case "completed": .completed
            case "failed": .failed
            case "attention": .attention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .paused: "paused"
        case .stopping: "stopping"
        case .stopped: "stopped"
        case .completed: "completed"
        case .failed: "failed"
        case .attention: "attention"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CampaignResponse.Variant {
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

extension ElevenLabs.CampaignResponse.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ui": .ui
            case "api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ui: "ui"
        case .api: "api"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CampaignResponse.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CampaignResponse.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "message": .message
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .message: "message"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CampaignResponse {
    public enum ChannelConfig: Hashable, Sendable, JSON.Coded {
        indirect case phoneChannelConfigOutput(ElevenLabs.PhoneChannelConfigOutput)
        indirect case whatsAppChannelConfig(ElevenLabs.WhatsAppChannelConfig)
        case other(JSON)
    }
}

extension ElevenLabs.CampaignResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case paused
        case stopping
        case stopped
        case completed
        case failed
        case attention
        case other(String)
    }
}

extension ElevenLabs.CampaignResponse {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case advanced
        case other(String)
    }
}

extension ElevenLabs.CampaignResponse {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ui
        case api
        case other(String)
    }
}

extension ElevenLabs.CampaignResponse {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case whatsapp
        case other(String)
    }
}

extension ElevenLabs.CampaignResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case message
        case other(String)
    }
}
