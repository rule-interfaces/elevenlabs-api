public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.TextToVoice {
    public struct CreatePreviews: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public var createPreviews: ElevenLabs.Path.V1.TextToVoice.CreatePreviews { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToVoice.CreatePreviews {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        voiceDescription: String,
        outputFormat: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.OutputFormat? = nil,
        text: String? = nil,
        autoGenerateText: Bool? = nil,
        loudness: Double? = nil,
        quality: Double? = nil,
        seed: Int64? = nil,
        guidanceScale: Double? = nil,
        shouldEnhance: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.createPreviews.create(
            ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery(outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.Create(
                voiceDescription: voiceDescription,
                text: text,
                autoGenerateText: autoGenerateText,
                loudness: loudness,
                quality: quality,
                seed: seed,
                guidanceScale: guidanceScale,
                shouldEnhance: shouldEnhance
            )
        )
    }
}
