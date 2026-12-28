public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct GeneratedVoice: Sendable {
        package let contract: ElevenLabsContracts.API
        package let generatedVoiceId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func generatedVoice(_ generatedVoiceId: String) -> ElevenLabs.Path.V1.GeneratedVoice { .init(contract: contract, generatedVoiceId: generatedVoiceId) }
}
