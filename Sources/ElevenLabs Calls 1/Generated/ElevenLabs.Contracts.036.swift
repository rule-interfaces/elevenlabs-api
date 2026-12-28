public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Voices.Item {
    public struct Samples: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Item {
    public var samples: ElevenLabs.Path.V1.Voices.Item.Samples { .init(contract: contract, voiceId: voiceId) }
}
