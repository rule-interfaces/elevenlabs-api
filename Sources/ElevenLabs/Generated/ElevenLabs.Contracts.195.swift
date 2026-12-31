public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_4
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
        xiWorkspaceId: String,
        name: String? = nil,
        address: String? = nil,
        notes: String? = nil,
        operatingHours: ElevenLabs.WorkingHours? = nil,
        customerFacingName: String? = nil,
        maxConcurrentAppointments: Int64? = nil,
        isActive: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse {
        try await self.contract.v1.reception.locations.replace(
            locationId: self.locationId,
            ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Locations.Request.Replace(
                name: name,
                address: address,
                notes: notes,
                operatingHours: operatingHours,
                customerFacingName: customerFacingName,
                maxConcurrentAppointments: maxConcurrentAppointments,
                isActive: isActive
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.locations.delete(locationId: self.locationId, ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
