public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var resultValue: String
        public var isError: Bool
        public var toolHasBeenCalled: Bool
        public let type: ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.TypeValue
        public var toolId: String?
        public var isBlocked: Bool?
        public var toolLatencySecs: Double?
        public var errorType: String?
        public var rawErrorMessage: String?
        public var dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?
        public var integrationId: String?
        public var credentialId: String?
        public var integrationConnectionId: String?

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
            integrationId: String? = nil,
            credentialId: String? = nil,
            integrationConnectionId: String? = nil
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
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.type = .apiIntegrationWebhook
        }

        private init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            toolHasBeenCalled: Bool,
            type: ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.TypeValue,
            toolId: String?,
            isBlocked: Bool?,
            toolLatencySecs: Double?,
            errorType: String?,
            rawErrorMessage: String?,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?,
            integrationId: String?,
            credentialId: String?,
            integrationConnectionId: String?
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
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptApiIntegrationWebhookToolsResultCommonModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}
