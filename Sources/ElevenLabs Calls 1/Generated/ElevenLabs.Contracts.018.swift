import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Settings {
    public struct Default: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices.Settings {
    public var `default`: ElevenLabs.Path.V1.Voices.Settings.Default { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices.Settings.Default {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSettingsResponseModel { try await self.contract.v1.voices.settings.`default`.get() }
}
