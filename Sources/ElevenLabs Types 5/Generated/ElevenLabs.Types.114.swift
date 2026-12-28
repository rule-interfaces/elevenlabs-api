public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolExecutionResponseModel: Hashable, Sendable, JSON.Coded {
        public var toolId: String
        public var toolRequestId: String
        public var conversationId: String
        public var agentId: String
        public var timestamp: Double
        public var latencySecs: Double
        public var id: String
        public var branchId: String?
        public var isError: Bool?
        public var requestPayload: String?
        public var responsePayload: String?
        public var errorMessage: String?
        public var errorType: String?
        public var toolCallDetails: ElevenLabs.ToolExecutionResponseModel.ToolCallDetails?

        public init(
            toolId: String,
            toolRequestId: String,
            conversationId: String,
            agentId: String,
            timestamp: Double,
            latencySecs: Double,
            id: String,
            branchId: String? = nil,
            isError: Bool? = nil,
            requestPayload: String? = nil,
            responsePayload: String? = nil,
            errorMessage: String? = nil,
            errorType: String? = nil,
            toolCallDetails: ElevenLabs.ToolExecutionResponseModel.ToolCallDetails? = nil
        ) {
            self.toolId = toolId
            self.toolRequestId = toolRequestId
            self.conversationId = conversationId
            self.agentId = agentId
            self.timestamp = timestamp
            self.latencySecs = latencySecs
            self.id = id
            self.branchId = branchId
            self.isError = isError
            self.requestPayload = requestPayload
            self.responsePayload = responsePayload
            self.errorMessage = errorMessage
            self.errorType = errorType
            self.toolCallDetails = toolCallDetails
        }
    }
}

extension ElevenLabs.ToolExecutionResponseModel.ToolCallDetails {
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

extension ElevenLabs.ToolExecutionResponseModel {
    public enum ToolCallDetails: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptToolCallWebhookDetails(ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails)
        indirect case conversationHistoryTranscriptToolCallClientDetails(ElevenLabs.ConversationHistoryTranscriptToolCallClientDetails)
        indirect case conversationHistoryTranscriptToolCallMcpDetails(ElevenLabs.ConversationHistoryTranscriptToolCallMCPDetails)
        indirect case conversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput(ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput)
        case other(JSON)
    }
}
