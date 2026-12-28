public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct VoiceChanger: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var voiceChanger: ElevenLabs.Path.V1.VoiceChanger { .init(contract: contract) }
}
