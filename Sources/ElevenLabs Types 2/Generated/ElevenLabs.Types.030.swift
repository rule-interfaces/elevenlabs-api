public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceCreateWebhookResponseModel: Hashable, Sendable, JSON.Coded {
        public var webhookId: String
        public var webhookSecret: String?

        public init(webhookId: String, webhookSecret: String? = nil) {
            self.webhookId = webhookId
            self.webhookSecret = webhookSecret
        }
    }
}
