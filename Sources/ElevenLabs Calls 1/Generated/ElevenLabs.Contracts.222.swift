public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Llm: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var llm: ElevenLabs.Path.V1.Convai.Llm { .init(contract: contract) }
}
