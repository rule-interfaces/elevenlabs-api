public import ElevenLabs_Contracts_3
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
        voiceDescription: String,
        outputFormat: ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.OutputFormat? = nil,
        text: String? = nil,
        autoGenerateText: Bool? = nil,
        loudness: Double? = nil,
        seed: Int64? = nil,
        guidanceScale: Double? = nil,
        streamPreviews: Bool? = nil,
        remixingSessionId: String? = nil,
        remixingSessionIterationId: String? = nil,
        promptStrength: Double? = nil,
        modelId: ElevenLabsContracts3.V1.TextToVoice.Request.Remix.ModelId? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.remix(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery(outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToVoice.Request.Remix(
                voiceDescription: voiceDescription,
                text: text,
                autoGenerateText: autoGenerateText,
                loudness: loudness,
                seed: seed,
                guidanceScale: guidanceScale,
                streamPreviews: streamPreviews,
                remixingSessionId: remixingSessionId,
                remixingSessionIterationId: remixingSessionIterationId,
                promptStrength: promptStrength,
                modelId: modelId
            )
        )
    }
}
