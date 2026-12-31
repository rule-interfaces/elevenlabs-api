public import Coder
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import IETF_RFC_3986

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
        name: String,
        xiWorkspaceId: String,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        description: String? = nil,
        isActive: Bool? = nil,
        availableHours: ElevenLabs.WorkingHours? = nil,
        photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        locationId: String? = nil,
        customerFacingName: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource {
        try await self.contract.v1.reception.assets.create(
            ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Assets.Request.Create(
                name: name,
                groups: groups,
                ungroupedRank: ungroupedRank,
                description: description,
                isActive: isActive,
                availableHours: availableHours,
                photoUrl: photoUrl,
                locationId: locationId,
                customerFacingName: customerFacingName
            )
        )
    }
}
