public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct TextToSpeech: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var textToSpeech: ElevenLabs.Path.V1.TextToSpeech { .init(contract: contract) }
}
