public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Agent.TransferRules {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let ruleId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent.TransferRules {
    public func callAsFunction(_ ruleId: String) -> ElevenLabs.Path.V1.Reception.Agent.TransferRules.Item { .init(contract: contract, agentId: agentId, ruleId: ruleId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.TransferRules.Item {
    public func replace(
        label: String,
        phoneNumber: String,
        condition: String,
        xiWorkspaceId: String,
        postDialDigits: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionTransferRule {
        try await self.contract.v1.reception.customerFacingAgents.transferRules.replace(
            agentId: self.agentId,
            ruleId: self.ruleId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Replace(label: label, phoneNumber: phoneNumber, condition: condition, postDialDigits: postDialDigits)
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.customerFacingAgents.transferRules.delete(
            agentId: self.agentId,
            ruleId: self.ruleId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
