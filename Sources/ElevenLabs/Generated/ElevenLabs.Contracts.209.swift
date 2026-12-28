public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.DubbingStep {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep {
    public var audio: ElevenLabs.Path.V1.DubbingStep.Audio { .init(contract: contract, dubbingId: dubbingId) }
}
