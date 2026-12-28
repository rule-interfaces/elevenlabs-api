public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.PhoneNumbers {
    public struct Assignments: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.PhoneNumbers {
    public var assignments: ElevenLabs.Path.V1.Reception.PhoneNumbers.Assignments { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.PhoneNumbers.Assignments {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionPhoneAssignment] {
        try await self.contract.v1.reception.phoneNumbers.assignments.list(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment {
        try await self.contract.v1.reception.phoneNumbers.assignments.create(headers, request)
    }
}
