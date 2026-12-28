public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct UserMemory: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var userMemory: ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory { .init(contract: contract, agentId: agentId) }
}
