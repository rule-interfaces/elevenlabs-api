public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct Convai: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var convai: ElevenLabs.Path.V1.Convai { .init(contract: contract) }
}
