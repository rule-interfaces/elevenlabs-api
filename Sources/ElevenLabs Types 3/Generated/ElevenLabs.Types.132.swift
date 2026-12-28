public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.TypeValue
        public var integrationId: String
        public var credentialId: String
        public var integrationConnectionId: String
        public var webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails
        public var functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails?

        public init(
            integrationId: String,
            credentialId: String,
            integrationConnectionId: String,
            webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails,
            functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails? = nil
        ) {
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.webhookDetails = webhookDetails
            self.functionDetails = functionDetails
            self.type = .apiIntegrationWebhook
        }

        private init(
            type: ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.TypeValue,
            integrationId: String,
            credentialId: String,
            integrationConnectionId: String,
            webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails,
            functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails?
        ) {
            self.type = type
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.webhookDetails = webhookDetails
            self.functionDetails = functionDetails
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}
