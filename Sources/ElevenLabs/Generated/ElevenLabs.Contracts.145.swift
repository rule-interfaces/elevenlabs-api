public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_4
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
        name: String,
        xiWorkspaceId: String,
        address: String? = nil,
        notes: String? = nil,
        operatingHours: ElevenLabs.WorkingHours? = nil,
        customerFacingName: String? = nil,
        maxConcurrentAppointments: Int64? = nil,
        isActive: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse {
        try await self.contract.v1.reception.locations.create(
            ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Locations.Request.Create(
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
}
