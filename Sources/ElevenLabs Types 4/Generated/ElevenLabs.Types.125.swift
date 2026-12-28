public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallCommonModelOutput: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var paramsAsJson: String
        public var toolHasBeenCalled: Bool
        public var type: ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.TypeValue?
        public var toolId: String?
        public var toolDetails: ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.ToolDetails?

        public init(
            requestId: String,
            toolName: String,
            paramsAsJson: String,
            toolHasBeenCalled: Bool,
            type: ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.TypeValue? = nil,
            toolId: String? = nil,
            toolDetails: ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.ToolDetails? = nil
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.paramsAsJson = paramsAsJson
            self.toolHasBeenCalled = toolHasBeenCalled
            self.type = type
            self.toolId = toolId
            self.toolDetails = toolDetails
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "webhook": .webhook
            case "client": .client
            case "mcp": .mcp
            case "workflow": .workflow
            case "api_integration_webhook": .apiIntegrationWebhook
            case "smb": .smb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .webhook: "webhook"
        case .client: "client"
        case .mcp: "mcp"
        case .workflow: "workflow"
        case .apiIntegrationWebhook: "api_integration_webhook"
        case .smb: "smb"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput.ToolDetails {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("api_integration_webhook") {
                    return .conversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput(
                        try ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("mcp") {
                    return .conversationHistoryTranscriptToolCallMcpDetails(try ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("webhook") {
                    return .conversationHistoryTranscriptToolCallWebhookDetails(try ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("client") {
                    return .conversationHistoryTranscriptToolCallClientDetails(try ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationHistoryTranscriptToolCallWebhookDetails(let value): try ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.coder.json(value)
                case .conversationHistoryTranscriptToolCallClientDetails(let value): try ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails.coder.json(value)
                case .conversationHistoryTranscriptToolCallMcpDetails(let value): try ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails.coder.json(value)

                case .conversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput(let value):
                    try ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case webhook
        case client
        case mcp
        case workflow
        case apiIntegrationWebhook
        case smb
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput {
    public enum ToolDetails: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptToolCallWebhookDetails(ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails)
        indirect case conversationHistoryTranscriptToolCallClientDetails(ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails)
        indirect case conversationHistoryTranscriptToolCallMcpDetails(ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails)
        indirect case conversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput(ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput)
        case other(JSON)
    }
}
