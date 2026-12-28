import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertingWebhookNotifier: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.AlertingWebhookNotifier.TypeValue.webhook)
        public let type: ElevenLabs.AlertingWebhookNotifier.TypeValue
        public var webhookId: String

        public init(webhookId: String) {
            self.webhookId = webhookId
            self.type = .webhook
        }

        private init(type: ElevenLabs.AlertingWebhookNotifier.TypeValue, webhookId: String) {
            self.type = type
            self.webhookId = webhookId
        }
    }
}

extension ElevenLabs.AlertingWebhookNotifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AlertingWebhookNotifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
