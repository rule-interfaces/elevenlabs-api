public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptResponseModel: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabs.ConversationHistoryTranscriptResponseModel.Role
        public var timeInCallSecs: Int64
        public var agentMetadata: ElevenLabs.AgentMetadata?
        public var message: String?
        public var multivoiceMessage: ElevenLabs.ConversationHistoryMultivoiceMessageModel?
        public var toolCalls: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput]?
        public var toolResults: [ElevenLabs.ConversationHistoryTranscriptResponseModel.ToolResults]?
        public var feedback: ElevenLabs.UserFeedback?
        public var llmOverride: String?
        public var producingLlm: String?
        public var conversationTurnMetrics: ElevenLabs.ConversationTurnMetrics?
        public var ragRetrievalInfo: ElevenLabs.RagRetrievalInfo?
        public var llmUsage: ElevenLabs.LLMUsageOutput?
        public var interrupted: Bool?
        public var ignoredAsBackchannel: Bool?
        public var platformEvent: ElevenLabs.ConversationHistoryTranscriptResponseModel.PlatformEvent?
        public var originalMessage: String?
        public var reasoning: [ElevenLabs.ConversationReasoningModel]?
        public var sourceMedium: ElevenLabs.ConversationHistoryTranscriptResponseModel.SourceMedium?
        public var sourceEventId: Int64?
        public var usedStaticKbDocumentIds: [String]?
        public var userIdentifier: String?
        public var id: String?
        public var createdAtUnixMs: Int64?
        public var triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]?
        public var fileInput: ElevenLabs.ConversationHistoryTranscriptFileInputResponseModel?
        public var fileInputs: [ElevenLabs.ConversationHistoryTranscriptFileInputResponseModel]?
        public var contextualUpdateInfo: ElevenLabs.ContextualUpdateInfo?
        public var reasoned: Bool?

        @inline(never)
        public init(
            role: ElevenLabs.ConversationHistoryTranscriptResponseModel.Role,
            timeInCallSecs: Int64,
            agentMetadata: ElevenLabs.AgentMetadata? = nil,
            message: String? = nil,
            multivoiceMessage: ElevenLabs.ConversationHistoryMultivoiceMessageModel? = nil,
            toolCalls: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput]? = nil,
            toolResults: [ElevenLabs.ConversationHistoryTranscriptResponseModel.ToolResults]? = nil,
            feedback: ElevenLabs.UserFeedback? = nil,
            llmOverride: String? = nil,
            producingLlm: String? = nil,
            conversationTurnMetrics: ElevenLabs.ConversationTurnMetrics? = nil,
            ragRetrievalInfo: ElevenLabs.RagRetrievalInfo? = nil,
            llmUsage: ElevenLabs.LLMUsageOutput? = nil,
            interrupted: Bool? = nil,
            ignoredAsBackchannel: Bool? = nil,
            platformEvent: ElevenLabs.ConversationHistoryTranscriptResponseModel.PlatformEvent? = nil,
            originalMessage: String? = nil,
            reasoning: [ElevenLabs.ConversationReasoningModel]? = nil,
            sourceMedium: ElevenLabs.ConversationHistoryTranscriptResponseModel.SourceMedium? = nil,
            sourceEventId: Int64? = nil,
            usedStaticKbDocumentIds: [String]? = nil,
            userIdentifier: String? = nil,
            id: String? = nil,
            createdAtUnixMs: Int64? = nil,
            triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]? = nil,
            fileInput: ElevenLabs.ConversationHistoryTranscriptFileInputResponseModel? = nil,
            fileInputs: [ElevenLabs.ConversationHistoryTranscriptFileInputResponseModel]? = nil,
            contextualUpdateInfo: ElevenLabs.ContextualUpdateInfo? = nil,
            reasoned: Bool? = nil
        ) {
            self.role = role
            self.timeInCallSecs = timeInCallSecs
            self.agentMetadata = agentMetadata
            self.message = message
            self.multivoiceMessage = multivoiceMessage
            self.toolCalls = toolCalls
            self.toolResults = toolResults
            self.feedback = feedback
            self.llmOverride = llmOverride
            self.producingLlm = producingLlm
            self.conversationTurnMetrics = conversationTurnMetrics
            self.ragRetrievalInfo = ragRetrievalInfo
            self.llmUsage = llmUsage
            self.interrupted = interrupted
            self.ignoredAsBackchannel = ignoredAsBackchannel
            self.platformEvent = platformEvent
            self.originalMessage = originalMessage
            self.reasoning = reasoning
            self.sourceMedium = sourceMedium
            self.sourceEventId = sourceEventId
            self.usedStaticKbDocumentIds = usedStaticKbDocumentIds
            self.userIdentifier = userIdentifier
            self.id = id
            self.createdAtUnixMs = createdAtUnixMs
            self.triggeredGuardrails = triggeredGuardrails
            self.fileInput = fileInput
            self.fileInputs = fileInputs
            self.contextualUpdateInfo = contextualUpdateInfo
            self.reasoned = reasoned
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel.ToolResults {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("api_integration_webhook") {
                    return .conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput(
                        try ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("system") {
                    return .conversationHistoryTranscriptSystemToolResultCommonModelOutput(try ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("workflow") {
                    return .conversationHistoryTranscriptWorkflowToolsResultCommonModelOutput(try ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput.coder.parse(json: json))
                }
                if json.isObject && ElevenLabs.has(json, ["request_id", "tool_name", "result_value", "is_error", "tool_has_been_called"]) {
                    return .conversationHistoryTranscriptOtherToolsResultCommonModel(try ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationHistoryTranscriptOtherToolsResultCommonModel(let value): try ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.coder.json(value)
                case .conversationHistoryTranscriptSystemToolResultCommonModelOutput(let value): try ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.coder.json(value)

                case .conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput(let value):
                    try ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.coder.json(value)

                case .conversationHistoryTranscriptWorkflowToolsResultCommonModelOutput(let value): try ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel.PlatformEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_turn_timeout": .userTurnTimeout
            case "skip_turn_wait_elapsed": .skipTurnWaitElapsed
            case "turn_stopped": .turnStopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userTurnTimeout: "user_turn_timeout"
        case .skipTurnWaitElapsed: "skip_turn_wait_elapsed"
        case .turnStopped: "turn_stopped"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel.SourceMedium {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio": .audio
            case "dtmf": .dtmf
            case "text": .text
            case "image": .image
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "audio"
        case .dtmf: "dtmf"
        case .text: "text"
        case .image: "image"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case agent
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel {
    public enum ToolResults: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptOtherToolsResultCommonModel(ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel)
        indirect case conversationHistoryTranscriptSystemToolResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput)
        indirect case conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput)
        indirect case conversationHistoryTranscriptWorkflowToolsResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput)
        case other(JSON)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel {
    public enum PlatformEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userTurnTimeout
        case skipTurnWaitElapsed
        case turnStopped
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptResponseModel {
    public enum SourceMedium: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case dtmf
        case text
        case image
        case file
        case other(String)
    }
}
