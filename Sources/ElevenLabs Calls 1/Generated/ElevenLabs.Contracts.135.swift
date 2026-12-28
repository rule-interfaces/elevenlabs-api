public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace.Webhook {
    public struct Deliveries: Sendable {
        package let contract: ElevenLabsContracts.API
        package let webhookId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.Webhook {
    public var deliveries: ElevenLabs.Path.V1.Workspace.Webhook.Deliveries { .init(contract: contract, webhookId: webhookId) }
}
