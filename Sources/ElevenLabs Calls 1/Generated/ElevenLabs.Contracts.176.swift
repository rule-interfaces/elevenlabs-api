public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Facts: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public var facts: ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Facts { .init(contract: contract, agentId: agentId) }
}
