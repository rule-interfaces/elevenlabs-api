public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct Studio: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var studio: ElevenLabs.Path.V1.Studio { .init(contract: contract) }
}
