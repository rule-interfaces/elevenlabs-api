public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.DubbingStep {
    public struct Transcripts: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep {
    public var transcripts: ElevenLabs.Path.V1.DubbingStep.Transcripts { .init(contract: contract, dubbingId: dubbingId) }
}
