public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public struct Segment: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public var segment: ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment { .init(contract: contract, dubbingId: dubbingId) }
}
