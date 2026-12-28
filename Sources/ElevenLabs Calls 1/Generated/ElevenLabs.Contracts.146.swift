public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Twilio: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var twilio: ElevenLabs.Path.V1.Convai.Twilio { .init(contract: contract) }
}
