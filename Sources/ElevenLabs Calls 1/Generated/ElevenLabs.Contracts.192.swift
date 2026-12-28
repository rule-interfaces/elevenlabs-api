public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Agent: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var agent: ElevenLabs.Path.V1.Convai.Agent { .init(contract: contract) }
}
