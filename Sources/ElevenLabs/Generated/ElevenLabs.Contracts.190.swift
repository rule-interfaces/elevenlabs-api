public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct TransferRules: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var transferRules: ElevenLabs.Path.V1.Reception.Agent.TransferRules { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.TransferRules {
    public func create(
        label: String,
        phoneNumber: String,
        condition: String,
        xiWorkspaceId: String,
        postDialDigits: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionTransferRule {
        try await self.contract.v1.reception.customerFacingAgents.transferRules.create(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Create(label: label, phoneNumber: phoneNumber, condition: condition, postDialDigits: postDialDigits)
        )
    }
}
