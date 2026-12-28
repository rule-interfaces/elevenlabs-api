public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Versions: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var versions: ElevenLabs.Path.V1.Convai.Agents.Item.Versions { .init(contract: contract, agentId: agentId) }
}
