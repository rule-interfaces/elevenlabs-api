public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Whatsapp: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var whatsapp: ElevenLabs.Path.V1.Convai.Whatsapp { .init(contract: contract) }
}
