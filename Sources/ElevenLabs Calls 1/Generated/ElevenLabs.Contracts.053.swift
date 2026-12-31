public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.TextToVoice {
    public struct Design: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public var design: ElevenLabs.Path.V1.TextToVoice.Design { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToVoice.Design {
    public func create(
        voiceDescription: String,
        outputFormat: ElevenLabsContracts3.V1.TextToVoice.Design.Request.CreateQuery.OutputFormat? = nil,
        modelId: ElevenLabsContracts3.V1.TextToVoice.Design.Request.Create.ModelId? = nil,
        text: String? = nil,
        autoGenerateText: Bool? = nil,
        loudness: Double? = nil,
        seed: Int64? = nil,
        guidanceScale: Double? = nil,
        streamPreviews: Bool? = nil,
        shouldEnhance: Bool? = nil,
        remixingSessionId: String? = nil,
        remixingSessionIterationId: String? = nil,
        quality: Double? = nil,
        referenceAudioBase64: String? = nil,
        promptStrength: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.design.create(
            ElevenLabsContracts3.V1.TextToVoice.Design.Request.CreateQuery(outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToVoice.Design.Request.Create(
                voiceDescription: voiceDescription,
                modelId: modelId,
                text: text,
                autoGenerateText: autoGenerateText,
                loudness: loudness,
                seed: seed,
                guidanceScale: guidanceScale,
                streamPreviews: streamPreviews,
                shouldEnhance: shouldEnhance,
                remixingSessionId: remixingSessionId,
                remixingSessionIterationId: remixingSessionIterationId,
                quality: quality,
                referenceAudioBase64: referenceAudioBase64,
                promptStrength: promptStrength
            )
        )
    }
}
