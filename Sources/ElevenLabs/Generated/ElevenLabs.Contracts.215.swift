public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.DubbingStep.Transcripts.Item {
    public struct Format: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let languageCode: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcripts.Item {
    public var format: ElevenLabs.Path.V1.DubbingStep.Transcripts.Item.Format { .init(contract: contract, dubbingId: dubbingId, languageCode: languageCode) }
}
