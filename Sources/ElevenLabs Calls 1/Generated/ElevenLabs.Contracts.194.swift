public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agent.Item {
    public struct KnowledgeBase: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item {
    public var knowledgeBase: ElevenLabs.Path.V1.Convai.Agent.Item.KnowledgeBase { .init(contract: contract, agentId: agentId) }
}
