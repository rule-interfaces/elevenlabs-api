import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingWebhookNotifierResponse: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.AlertingWebhookNotifierResponse.TypeValue.webhook)
        public let type: ElevenLabs.AlertingWebhookNotifierResponse.TypeValue
        public var webhookId: String

        public init(webhookId: String) {
            self.webhookId = webhookId
            self.type = .webhook
        }

        private init(type: ElevenLabs.AlertingWebhookNotifierResponse.TypeValue, webhookId: String) {
            self.type = type
            self.webhookId = webhookId
        }
    }
}

extension ElevenLabs.AlertingWebhookNotifierResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AlertingWebhookNotifierResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
