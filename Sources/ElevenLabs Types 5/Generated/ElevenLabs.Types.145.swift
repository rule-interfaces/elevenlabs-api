public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var resultValue: String
        public var isError: Bool
        public var toolHasBeenCalled: Bool
        public let type: ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.TypeValue
        public var toolId: String?
        public var isBlocked: Bool?
        public var toolLatencySecs: Double?
        public var errorType: String?
        public var rawErrorMessage: String?
        public var dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?
        public var result: ElevenLabs.WorkflowToolResponseModelInput?

        public init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            toolHasBeenCalled: Bool,
            toolId: String? = nil,
            isBlocked: Bool? = nil,
            toolLatencySecs: Double? = nil,
            errorType: String? = nil,
            rawErrorMessage: String? = nil,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]? = nil,
            result: ElevenLabs.WorkflowToolResponseModelInput? = nil
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.toolHasBeenCalled = toolHasBeenCalled
            self.toolId = toolId
            self.isBlocked = isBlocked
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.result = result
            self.type = .workflow
        }

        private init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            toolHasBeenCalled: Bool,
            type: ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.TypeValue,
            toolId: String?,
            isBlocked: Bool?,
            toolLatencySecs: Double?,
            errorType: String?,
            rawErrorMessage: String?,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?,
            result: ElevenLabs.WorkflowToolResponseModelInput?
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.toolHasBeenCalled = toolHasBeenCalled
            self.type = type
            self.toolId = toolId
            self.isBlocked = isBlocked
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.result = result
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptWorkflowToolsResultCommonModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow
    }
}
