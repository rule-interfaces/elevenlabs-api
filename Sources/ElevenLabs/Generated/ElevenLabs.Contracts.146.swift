public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.PhoneNumbers {
    public struct PhoneAssignment: Sendable {
        package let contract: ElevenLabsContracts.API
        package let phoneAssignmentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.PhoneNumbers {
    public func phoneAssignment(_ phoneAssignmentId: String) -> ElevenLabs.Path.V1.Reception.PhoneNumbers.PhoneAssignment { .init(contract: contract, phoneAssignmentId: phoneAssignmentId) }
}

extension ElevenLabs.Path.V1.Reception.PhoneNumbers.PhoneAssignment {
    public func update(
        _ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Update
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment {
        try await self.contract.v1.reception.phoneNumbers.assignments.update(phoneAssignmentId: self.phoneAssignmentId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.reception.phoneNumbers.assignments.delete(
            phoneAssignmentId: self.phoneAssignmentId,
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
