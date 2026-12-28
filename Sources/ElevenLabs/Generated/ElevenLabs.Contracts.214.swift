public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.DubbingStep.Transcripts {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let languageCode: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcripts {
    public func callAsFunction(_ languageCode: String) -> ElevenLabs.Path.V1.DubbingStep.Transcripts.Item { .init(contract: contract, dubbingId: dubbingId, languageCode: languageCode) }
}
