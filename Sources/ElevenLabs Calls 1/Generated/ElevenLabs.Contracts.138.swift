public import ElevenLabs_Types

extension ElevenLabs.Path.V1.SpeechToText {
    public struct Transcripts: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.SpeechToText {
    public var transcripts: ElevenLabs.Path.V1.SpeechToText.Transcripts { .init(contract: contract) }
}
