public import Coder
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import IETF_RFC_3986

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
        xiWorkspaceId: String,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        name: String? = nil,
        description: String? = nil,
        isActive: Bool? = nil,
        availableHours: ElevenLabs.WorkingHours? = nil,
        photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        locationId: String? = nil,
        customerFacingName: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource {
        try await self.contract.v1.reception.assets.replace(
            assetId: self.assetId,
            ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Assets.Request.Replace(
                groups: groups,
                ungroupedRank: ungroupedRank,
                name: name,
                description: description,
                isActive: isActive,
                availableHours: availableHours,
                photoUrl: photoUrl,
                locationId: locationId,
                customerFacingName: customerFacingName
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.assets.delete(assetId: self.assetId, ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
