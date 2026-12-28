import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Link: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var link: ElevenLabs.Path.V1.Convai.Agents.Item.Link { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Link {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentLinkResponseModel { try await self.contract.v1.convai.agents.link.get(agentId: self.agentId) }
}
