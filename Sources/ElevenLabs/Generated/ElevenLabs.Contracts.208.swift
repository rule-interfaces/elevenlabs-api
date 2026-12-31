public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.DubbingStep {
    public struct Transcript: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep {
    public var transcript: ElevenLabs.Path.V1.DubbingStep.Transcript { .init(contract: contract, dubbingId: dubbingId) }
}
