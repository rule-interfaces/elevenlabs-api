public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agent {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agent {
    public func callAsFunction(_ agentId: String) -> ElevenLabs.Path.V1.Convai.Agent.Item { .init(contract: contract, agentId: agentId) }
}
