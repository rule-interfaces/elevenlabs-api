public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Reception.Agent.Rules {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let ruleId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent.Rules {
    public func callAsFunction(_ ruleId: String) -> ElevenLabs.Path.V1.Reception.Agent.Rules.Item { .init(contract: contract, agentId: agentId, ruleId: ruleId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Rules.Item {
    public func replace(
        title: String,
        description: String,
        xiWorkspaceId: String,
        priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.Priority? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentRule {
        try await self.contract.v1.reception.customerFacingAgents.rules.replace(
            agentId: self.agentId,
            ruleId: self.ruleId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace(title: title, description: description, priority: priority)
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.customerFacingAgents.rules.delete(
            agentId: self.agentId,
            ruleId: self.ruleId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
