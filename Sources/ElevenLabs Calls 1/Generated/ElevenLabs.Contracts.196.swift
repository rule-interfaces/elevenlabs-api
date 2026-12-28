public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agent.Item {
    public struct LlmUsage: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item {
    public var llmUsage: ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage { .init(contract: contract, agentId: agentId) }
}
