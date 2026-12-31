public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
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
    public func update(customerFacingAgentId: String, xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment {
        try await self.contract.v1.reception.phoneNumbers.assignments.update(
            phoneAssignmentId: self.phoneAssignmentId,
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Update(customerFacingAgentId: customerFacingAgentId)
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.reception.phoneNumbers.assignments.delete(
            phoneAssignmentId: self.phoneAssignmentId,
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
