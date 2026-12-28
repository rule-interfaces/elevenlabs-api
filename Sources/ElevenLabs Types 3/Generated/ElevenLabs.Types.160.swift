import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput.TypeValue.apiIntegrationWebhook)
        public let type: ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput.TypeValue
        public var webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails
        public var integrationId: String?
        public var credentialId: String?
        public var integrationConnectionId: String?
        public var functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails?

        public init(
            webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails,
            integrationId: String? = nil,
            credentialId: String? = nil,
            integrationConnectionId: String? = nil,
            functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails? = nil
        ) {
            self.webhookDetails = webhookDetails
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.functionDetails = functionDetails
            self.type = .apiIntegrationWebhook
        }

        private init(
            type: ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput.TypeValue,
            webhookDetails: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails,
            integrationId: String?,
            credentialId: String?,
            integrationConnectionId: String?,
            functionDetails: ElevenLabs.ConversationHistoryTranscriptToolCallIntegrationFunctionDetails?
        ) {
            self.type = type
            self.webhookDetails = webhookDetails
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.integrationConnectionId = integrationConnectionId
            self.functionDetails = functionDetails
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallApiIntegrationWebhookDetailsInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}
