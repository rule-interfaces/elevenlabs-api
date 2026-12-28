public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Location: Sendable {
        package let contract: ElevenLabsContracts.API
        package let locationId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func location(_ locationId: String) -> ElevenLabs.Path.V1.Reception.Location { .init(contract: contract, locationId: locationId) }
}

extension ElevenLabs.Path.V1.Reception.Location {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse {
        try await self.contract.v1.reception.locations.get(locationId: self.locationId, ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Locations.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse {
        try await self.contract.v1.reception.locations.replace(locationId: self.locationId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.locations.delete(locationId: self.locationId, ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
