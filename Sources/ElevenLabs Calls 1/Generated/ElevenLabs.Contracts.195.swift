import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase {
    public struct Size: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase {
    public var size: ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase.Size { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase.Size {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentKnowledgebaseSizeResponseModel { try await self.contract.v1.convai.agent.knowledgeBase.size.get(agentId: self.agentId) }
}
