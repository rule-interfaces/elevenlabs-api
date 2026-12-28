import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolNestedToolsStepModelOutput: Hashable, Sendable, JSON.Coded {
        public var stepLatencySecs: Double
        @Absent(ElevenLabs.WorkflowToolNestedToolsStepModelOutput.TypeValue.nestedTools)
        public let type: ElevenLabs.WorkflowToolNestedToolsStepModelOutput.TypeValue
        public var nodeId: String
        public var requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput]
        public var results: [ElevenLabs.WorkflowToolNestedToolsStepModelOutput.Results]
        public var isSuccessful: Bool

        public init(
            stepLatencySecs: Double,
            nodeId: String,
            requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput],
            results: [ElevenLabs.WorkflowToolNestedToolsStepModelOutput.Results],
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
            type: ElevenLabs.WorkflowToolNestedToolsStepModelOutput.TypeValue,
            nodeId: String,
            requests: [ElevenLabs.ConversationHistoryTranscriptToolCallCommonModelOutput],
            results: [ElevenLabs.WorkflowToolNestedToolsStepModelOutput.Results],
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

extension ElevenLabs.WorkflowToolNestedToolsStepModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolNestedToolsStepModelOutput.Results {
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

extension ElevenLabs.WorkflowToolNestedToolsStepModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nestedTools = "nested_tools"
    }
}

extension ElevenLabs.WorkflowToolNestedToolsStepModelOutput {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTranscriptOtherToolsResultCommonModel(ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel)
        indirect case conversationHistoryTranscriptSystemToolResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput)
        indirect case conversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput)
        indirect case conversationHistoryTranscriptWorkflowToolsResultCommonModelOutput(ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelOutput)
        case other(JSON)
    }
}
