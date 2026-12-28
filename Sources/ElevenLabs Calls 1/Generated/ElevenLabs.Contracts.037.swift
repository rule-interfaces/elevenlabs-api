import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Item {
    public struct Settings: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Item {
    public var settings: ElevenLabs.Path.V1.Voices.Item.Settings { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Item.Settings {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSettingsResponseModel { try await self.contract.v1.voices.settings.get(voiceId: self.voiceId) }
}
