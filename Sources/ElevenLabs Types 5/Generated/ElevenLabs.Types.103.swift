public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptCommonModelInput: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.Role
        public var timeInCallSecs: Int64
        public var agentMetadata: ElevenLabs.AgentMetadata?
        public var message: String?
        public var multivoiceMessage: ElevenLabs.ConversationHistoryMultivoiceMessageModel?
        public var toolCalls: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput]?
        public var toolResults: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput.ToolResults]?
        public var feedback: ElevenLabs.UserFeedback?
        public var llmOverride: String?
        public var producingLlm: String?
        public var conversationTurnMetrics: ElevenLabs.ConversationTurnMetrics?
        public var ragRetrievalInfo: ElevenLabs.RagRetrievalInfo?
        public var llmUsage: ElevenLabs.LLMUsageInput?
        public var interrupted: Bool?
        public var ignoredAsBackchannel: Bool?
        public var platformEvent: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.PlatformEvent?
        public var originalMessage: String?
        public var reasoning: [ElevenLabs.ConversationReasoningModel]?
        public var sourceMedium: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.SourceMedium?
        public var sourceEventId: Int64?
        public var usedStaticKbDocumentIds: [String]?
        public var userIdentifier: String?
        public var id: String?
        public var createdAtUnixMs: Int64?
        public var triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]?

        public init(
            role: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.Role,
            timeInCallSecs: Int64,
            agentMetadata: ElevenLabs.AgentMetadata? = nil,
            message: String? = nil,
            multivoiceMessage: ElevenLabs.ConversationHistoryMultivoiceMessageModel? = nil,
            toolCalls: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput]? = nil,
            toolResults: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput.ToolResults]? = nil,
            feedback: ElevenLabs.UserFeedback? = nil,
            llmOverride: String? = nil,
            producingLlm: String? = nil,
            conversationTurnMetrics: ElevenLabs.ConversationTurnMetrics? = nil,
            ragRetrievalInfo: ElevenLabs.RagRetrievalInfo? = nil,
            llmUsage: ElevenLabs.LLMUsageInput? = nil,
            interrupted: Bool? = nil,
            ignoredAsBackchannel: Bool? = nil,
            platformEvent: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.PlatformEvent? = nil,
            originalMessage: String? = nil,
            reasoning: [ElevenLabs.ConversationReasoningModel]? = nil,
            sourceMedium: ElevenLabs.ConversationHistoryTranscriptCommonModelInput.SourceMedium? = nil,
            sourceEventId: Int64? = nil,
            usedStaticKbDocumentIds: [String]? = nil,
            userIdentifier: String? = nil,
            id: String? = nil,
            createdAtUnixMs: Int64? = nil,
            triggeredGuardrails: [ElevenLabs.TriggeredGuardrailCommonModel]? = nil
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
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput.Role {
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

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput.ToolResults {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .conversationHistoryTranscriptSystemToolResultCommonModelInput(try ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("api_integration_webhook") {
                    return .conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput(
                        try ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("workflow") {
                    return .conversationHistoryTranscriptWorkflowToolsResultCommonModelInput(try ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.coder.parse(json: json))
                }
                if json.isObject && ElevenLabs.has(json, ["request_id", "tool_name", "result_value", "is_error", "tool_has_been_called"]) {
                    return .conversationHistoryTranscriptOtherToolsResultCommonModel(try ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationHistoryTranscriptOtherToolsResultCommonModel(let value): try ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.coder.json(value)
                case .conversationHistoryTranscriptSystemToolResultCommonModelInput(let value): try ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput.coder.json(value)

                case .conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput(let value):
                    try ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.coder.json(value)

                case .conversationHistoryTranscriptWorkflowToolsResultCommonModelInput(let value): try ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput.PlatformEvent {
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

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput.SourceMedium {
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

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case agent
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput {
    public enum ToolResults: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptOtherToolsResultCommonModel(ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel)
        indirect case conversationHistoryTranscriptSystemToolResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput)
        indirect case conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput)
        indirect case conversationHistoryTranscriptWorkflowToolsResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput)
        case other(JSON)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput {
    public enum PlatformEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userTurnTimeout
        case skipTurnWaitElapsed
        case turnStopped
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryTranscriptCommonModelInput {
    public enum SourceMedium: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case dtmf
        case text
        case image
        case file
        case other(String)
    }
}
