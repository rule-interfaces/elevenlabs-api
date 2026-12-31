public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct Rules: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var rules: ElevenLabs.Path.V1.Reception.Agent.Rules { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Rules {
    public func create(
        title: String,
        description: String,
        xiWorkspaceId: String,
        priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.Priority? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentRule {
        try await self.contract.v1.reception.customerFacingAgents.rules.create(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create(title: title, description: description, priority: priority)
        )
    }
}
