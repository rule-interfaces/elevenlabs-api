import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets {
    public struct AssignableUsers: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets {
    public var assignableUsers: ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets.AssignableUsers { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets.AssignableUsers {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.AssignableUserResponseModel] {
        try await self.contract.v1.convai.agents.triageTickets.assignableUsers.list(agentId: self.agentId)
    }
}
