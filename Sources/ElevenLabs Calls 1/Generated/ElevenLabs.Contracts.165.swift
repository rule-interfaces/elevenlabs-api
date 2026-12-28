import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Agents.Item.Issues {
    public struct AssignableUsers: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Issues {
    public var assignableUsers: ElevenLabs.Path.V1.Convai.Agents.Item.Issues.AssignableUsers { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Issues.AssignableUsers {
    public func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.AssignableUserResponseModel] { try await self.contract.v1.convai.agents.issues.assignableUsers.list(agentId: self.agentId) }
}
