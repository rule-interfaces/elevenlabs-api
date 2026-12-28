public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentWorkspaceOverridesOutput: Hashable, Sendable, JSON.Coded {
        public var conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook?
        public var webhooks: ElevenLabs.ConvAIWebhooks?

        public init(conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook? = nil, webhooks: ElevenLabs.ConvAIWebhooks? = nil) {
            self.conversationInitiationClientDataWebhook = conversationInitiationClientDataWebhook
            self.webhooks = webhooks
        }
    }
}
