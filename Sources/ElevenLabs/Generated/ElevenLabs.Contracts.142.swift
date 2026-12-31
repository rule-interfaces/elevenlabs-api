public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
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
        customerFacingAgentId: String,
        xiWorkspaceId: String,
        areaCodes: [String]? = nil,
        numberType: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.NumberType? = nil,
        idempotencyKey: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment {
        try await self.contract.v1.reception.phoneNumbers.assignments.create(
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create(
                customerFacingAgentId: customerFacingAgentId,
                areaCodes: areaCodes,
                numberType: numberType,
                idempotencyKey: idempotencyKey
            )
        )
    }
}
