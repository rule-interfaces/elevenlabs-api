public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Voices {
    public struct Settings: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices {
    public var settings: ElevenLabs.Path.V1.Voices.Settings { .init(contract: contract) }
}
