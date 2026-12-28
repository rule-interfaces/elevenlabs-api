public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct LlmUsage: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var llmUsage: ElevenLabs.Path.V1.Convai.LlmUsage { .init(contract: contract) }
}
