public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Staff: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var staff: ElevenLabs.Path.V1.Reception.Staff { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Staff {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionStaffResource] {
        try await self.contract.v1.reception.staff.list(ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Staff.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.create(headers, request)
    }
}
