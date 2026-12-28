public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public struct Render: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public var render: ElevenLabs.Path.V1.Dubbing.ResourceStep.Render { .init(contract: contract, dubbingId: dubbingId) }
}
