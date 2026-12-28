public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct StaffStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let staffId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func staff(_ staffId: String) -> ElevenLabs.Path.V1.Reception.StaffStep { .init(contract: contract, staffId: staffId) }
}

extension ElevenLabs.Path.V1.Reception.StaffStep {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.get(staffId: self.staffId, ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Staff.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.replace(staffId: self.staffId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.staff.delete(staffId: self.staffId, ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
