public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var resultValue: String
        public var isError: Bool
        public var isBlocked: Bool
        public var toolHasBeenCalled: Bool
        public var toolLatencySecs: Double
        public var errorType: String
        public var rawErrorMessage: String
        public var dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]
        public let type: ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.TypeValue
        public var integrationId: String
        public var credentialId: String
        public var integrationConnectionId: String
        public var toolId: String?

        public init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            isBlocked: Bool,
            toolHasBeenCalled: Bool,
            toolLatencySecs: Double,
            errorType: String,
            rawErrorMessage: String,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel],
            integrationId: String,
            credentialId: String,
            integrationConnectionId: String,
            toolId: String? = nil
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.isBlocked = isBlocked
            self.toolHasBeenCalled = toolHasBeenCalled
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.toolId = toolId
            self.type = .apiIntegrationWebhook
        }

        private init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            isBlocked: Bool,
            toolHasBeenCalled: Bool,
            toolLatencySecs: Double,
            errorType: String,
            rawErrorMessage: String,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel],
            type: ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.TypeValue,
            integrationId: String,
            credentialId: String,
            integrationConnectionId: String,
            toolId: String?
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.isBlocked = isBlocked
            self.toolHasBeenCalled = toolHasBeenCalled
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.type = type
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.toolId = toolId
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}
