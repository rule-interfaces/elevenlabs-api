public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Asset: Sendable {
        package let contract: ElevenLabsContracts.API
        package let assetId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func asset(_ assetId: String) -> ElevenLabs.Path.V1.Reception.Asset { .init(contract: contract, assetId: assetId) }
}

extension ElevenLabs.Path.V1.Reception.Asset {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource {
        try await self.contract.v1.reception.assets.get(assetId: self.assetId, ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Assets.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource {
        try await self.contract.v1.reception.assets.replace(assetId: self.assetId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.assets.delete(assetId: self.assetId, ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
