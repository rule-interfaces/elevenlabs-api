public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWebhookResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var webhookId: String
        public var webhookUrl: String
        public var isDisabled: Bool
        public var isAutoDisabled: Bool
        public var createdAtUnix: Int64
        public var authType: ElevenLabs.WorkspaceWebhookResponseModel.AuthType
        public var usage: [ElevenLabs.WorkspaceWebhookUsageResponseModel]?
        public var events: [ElevenLabs.WorkspaceWebhookResponseModel.Events]?
        public var mostRecentFailureErrorCode: Int64?
        public var mostRecentFailureTimestamp: Int64?

        public init(
            name: String,
            webhookId: String,
            webhookUrl: String,
            isDisabled: Bool,
            isAutoDisabled: Bool,
            createdAtUnix: Int64,
            authType: ElevenLabs.WorkspaceWebhookResponseModel.AuthType,
            usage: [ElevenLabs.WorkspaceWebhookUsageResponseModel]? = nil,
            events: [ElevenLabs.WorkspaceWebhookResponseModel.Events]? = nil,
            mostRecentFailureErrorCode: Int64? = nil,
            mostRecentFailureTimestamp: Int64? = nil
        ) {
            self.name = name
            self.webhookId = webhookId
            self.webhookUrl = webhookUrl
            self.isDisabled = isDisabled
            self.isAutoDisabled = isAutoDisabled
            self.createdAtUnix = createdAtUnix
            self.authType = authType
            self.usage = usage
            self.events = events
            self.mostRecentFailureErrorCode = mostRecentFailureErrorCode
            self.mostRecentFailureTimestamp = mostRecentFailureTimestamp
        }
    }
}

extension ElevenLabs.WorkspaceWebhookResponseModel.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hmac": .hmac
            case "oauth2": .oauth2
            case "mtls": .mtls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hmac: "hmac"
        case .oauth2: "oauth2"
        case .mtls: "mtls"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceWebhookResponseModel.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice_library_removal_notice": .voiceLibraryRemovalNotice
            case "speech_to_text": .speechToText
            case "agent_qa": .agentQa
            case "flows": .flows
            case "support_ticket": .supportTicket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voiceLibraryRemovalNotice: "voice_library_removal_notice"
        case .speechToText: "speech_to_text"
        case .agentQa: "agent_qa"
        case .flows: "flows"
        case .supportTicket: "support_ticket"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceWebhookResponseModel {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmac
        case oauth2
        case mtls
        case other(String)
    }
}

extension ElevenLabs.WorkspaceWebhookResponseModel {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voiceLibraryRemovalNotice
        case speechToText
        case agentQa
        case flows
        case supportTicket
        case other(String)
    }
}
