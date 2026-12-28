public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace {
    public struct Webhook: Sendable {
        package let contract: ElevenLabsContracts.API
        package let webhookId: String
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public func webhook(_ webhookId: String) -> ElevenLabs.Path.V1.Workspace.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension ElevenLabs.Path.V1.Workspace.Webhook {
    public func update(
        isDisabled: Bool,
        name: String,
        retryEnabled: Bool? = nil,
        requestHeaders: [String: String]? = nil,
        events: [ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.Events]? = nil,
        logRedactedFields: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PatchWorkspaceWebhookResponseModel {
        try await self.contract.v1.workspace.webhooks.update(
            webhookId: self.webhookId,
            ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update(
                isDisabled: isDisabled,
                name: name,
                retryEnabled: retryEnabled,
                requestHeaders: requestHeaders,
                events: events,
                logRedactedFields: logRedactedFields
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceWebhookResponseModel { try await self.contract.v1.workspace.webhooks.delete(webhookId: self.webhookId) }

    public func test(webhookType: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.WebhookType) async throws(ElevenLabs.Failure) -> ElevenLabs.WebhookSendResultResponseModel {
        try await self.contract.v1.workspace.webhooks.test(webhookId: self.webhookId, ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test(webhookType: webhookType))
    }
}
