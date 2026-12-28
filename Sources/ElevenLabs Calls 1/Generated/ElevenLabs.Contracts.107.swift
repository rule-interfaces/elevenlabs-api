import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Workspaces.ApiKeys {
    public struct Disable: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspaces.ApiKeys {
    public var disable: ElevenLabs.Path.V1.Workspaces.ApiKeys.Disable { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspaces.ApiKeys.Disable {
    public func create(apiKeyName: String) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.workspaces.apiKeys.disable.create(ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request.CreateQuery(apiKeyName: apiKeyName))
    }
}
