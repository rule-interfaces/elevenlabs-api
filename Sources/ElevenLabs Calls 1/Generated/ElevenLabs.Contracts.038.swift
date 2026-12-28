import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Voices.Item.Settings {
    public struct Edit: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Item.Settings {
    public var edit: ElevenLabs.Path.V1.Voices.Item.Settings.Edit { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Item.Settings.Edit {
    public func create(
        stability: Double? = nil,
        useSpeakerBoost: Bool? = nil,
        similarityBoost: Double? = nil,
        style: Double? = nil,
        speed: Double? = nil,
        cloneStrength: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.EditVoiceSettingsResponseModel {
        try await self.contract.v1.voices.settings.edit.create(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.Voices.Settings.Edit.Request.Create(
                stability: stability,
                useSpeakerBoost: useSpeakerBoost,
                similarityBoost: similarityBoost,
                style: style,
                speed: speed,
                cloneStrength: cloneStrength
            )
        )
    }
}
