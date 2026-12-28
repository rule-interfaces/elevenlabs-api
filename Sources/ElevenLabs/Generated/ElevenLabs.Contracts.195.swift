public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct Conversations: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var conversations: ElevenLabs.Path.V1.Reception.Agent.Conversations { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Conversations {
    public func list(
        _ query: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListHeaders
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationsPage {
        try await self.contract.v1.reception.customerFacingAgents.conversations.list(agentId: self.agentId, query, headers)
    }
}
