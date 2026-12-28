import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolNestedToolsStepModelInput: Hashable, Sendable, JSON.Coded {
        public var stepLatencySecs: Double
        @Absent(ElevenLabs.WorkflowToolNestedToolsStepModelInput.TypeValue.nestedTools)
        public let type: ElevenLabs.WorkflowToolNestedToolsStepModelInput.TypeValue
        public var nodeId: String
        public var requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput]
        public var results: [ElevenLabs.WorkflowToolNestedToolsStepModelInput.Results]
        public var isSuccessful: Bool

        public init(
            stepLatencySecs: Double,
            nodeId: String,
            requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput],
            results: [ElevenLabs.WorkflowToolNestedToolsStepModelInput.Results],
            isSuccessful: Bool
        ) {
            self.stepLatencySecs = stepLatencySecs
            self.nodeId = nodeId
            self.requests = requests
            self.results = results
            self.isSuccessful = isSuccessful
            self.type = .nestedTools
        }

        private init(
            stepLatencySecs: Double,
            type: ElevenLabs.WorkflowToolNestedToolsStepModelInput.TypeValue,
            nodeId: String,
            requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelInput],
            results: [ElevenLabs.WorkflowToolNestedToolsStepModelInput.Results],
            isSuccessful: Bool
        ) {
            self.stepLatencySecs = stepLatencySecs
            self.type = type
            self.nodeId = nodeId
            self.requests = requests
            self.results = results
            self.isSuccessful = isSuccessful
        }
    }
}

extension ElevenLabs.WorkflowToolNestedToolsStepModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolNestedToolsStepModelInput.Results {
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

extension ElevenLabs.WorkflowToolNestedToolsStepModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nestedTools = "nested_tools"
    }
}

extension ElevenLabs.WorkflowToolNestedToolsStepModelInput {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptOtherToolsResultCommonModel(ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel)
        indirect case conversationHistoryTranscriptSystemToolResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelInput)
        indirect case conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput)
        indirect case conversationHistoryTranscriptWorkflowToolsResultCommonModelInput(ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput)
        case other(JSON)
    }
}
