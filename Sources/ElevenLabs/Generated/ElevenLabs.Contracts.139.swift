public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Assets: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var assets: ElevenLabs.Path.V1.Reception.Assets { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Assets {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionAssetResource] {
        try await self.contract.v1.reception.assets.list(ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Assets.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource {
        try await self.contract.v1.reception.assets.create(headers, request)
    }
}
