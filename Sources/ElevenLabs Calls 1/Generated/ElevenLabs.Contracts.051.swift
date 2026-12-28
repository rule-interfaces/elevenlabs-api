import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1 {
    public struct TextToVoice: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var textToVoice: ElevenLabs.Path.V1.TextToVoice { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public func create(
        voiceName: String,
        voiceDescription: String,
        generatedVoiceId: String,
        labels: [String: String]? = nil,
        playedNotSelectedVoiceIds: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceResponseModel {
        try await self.contract.v1.textToVoice.create(
            ElevenLabsContracts3.V1.TextToVoice.Request.Create(
                voiceName: voiceName,
                voiceDescription: voiceDescription,
                generatedVoiceId: generatedVoiceId,
                labels: labels,
                playedNotSelectedVoiceIds: playedNotSelectedVoiceIds
            )
        )
    }
}
