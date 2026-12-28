public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct Usage: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var usage: ElevenLabs.Path.V1.Usage { .init(contract: contract) }
}
