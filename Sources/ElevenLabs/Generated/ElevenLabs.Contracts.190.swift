public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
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
        _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentRule {
        try await self.contract.v1.reception.customerFacingAgents.rules.create(agentId: self.agentId, headers, request)
    }
}
