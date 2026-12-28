public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Locations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var locations: ElevenLabs.Path.V1.Reception.Locations { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Locations {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionLocationResponse] {
        try await self.contract.v1.reception.locations.list(ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Locations.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse {
        try await self.contract.v1.reception.locations.create(headers, request)
    }
}
