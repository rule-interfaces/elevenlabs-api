public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Exotel: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var exotel: ElevenLabs.Path.V1.Convai.Exotel { .init(contract: contract) }
}
