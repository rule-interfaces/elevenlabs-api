public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.TextToVoice {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.TextToVoice.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToVoice.Item {
    public func remix(
        _ query: ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery,
        _ request: ElevenLabsContracts3.V1.TextToVoice.Request.Remix
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.remix(voiceId: self.voiceId, query, request)
    }
}
