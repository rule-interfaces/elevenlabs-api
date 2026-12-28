import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Workspace {
    public struct Webhooks: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var webhooks: ElevenLabs.Path.V1.Workspace.Webhooks { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Webhooks {
    public func list(includeUsages: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceWebhookListResponseModel {
        try await self.contract.v1.workspace.webhooks.list(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.ListQuery(includeUsages: includeUsages))
    }

    public func create(settings: ElevenLabs.WebhookHMACSettings) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateWebhookResponseModel {
        try await self.contract.v1.workspace.webhooks.create(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Create(settings: settings))
    }
}
