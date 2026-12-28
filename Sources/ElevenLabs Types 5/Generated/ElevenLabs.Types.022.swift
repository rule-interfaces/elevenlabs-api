public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWebhookListResponseModel: Hashable, Sendable, JSON.Coded {
        public var webhooks: [ElevenLabs.WorkspaceWebhookResponseModel]

        public init(webhooks: [ElevenLabs.WorkspaceWebhookResponseModel]) {
            self.webhooks = webhooks
        }
    }
}
