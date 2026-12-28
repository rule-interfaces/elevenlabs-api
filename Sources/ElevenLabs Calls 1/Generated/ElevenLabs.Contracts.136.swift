import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Webhook {
    public struct Delivery: Sendable {
        package let contract: ElevenLabsContracts.API
        package let webhookId: String
        package let deliveryId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.Webhook {
    public func delivery(_ deliveryId: String) -> ElevenLabs.Path.V1.Workspace.Webhook.Delivery { .init(contract: contract, webhookId: webhookId, deliveryId: deliveryId) }
}

extension ElevenLabs.Path.V1.Workspace.Webhook.Delivery {
    public func redeliver() async throws(ElevenLabs.Failure) -> ElevenLabs.WebhookSendResultResponseModel {
        try await self.contract.v1.workspace.webhooks.deliveries.redeliver(webhookId: self.webhookId, deliveryId: self.deliveryId)
    }
}
