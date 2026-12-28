public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Entities: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public var entities: ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Entities { .init(contract: contract, agentId: agentId) }
}
