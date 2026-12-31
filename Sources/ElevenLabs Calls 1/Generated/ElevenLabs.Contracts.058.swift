public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Studio {
    public struct Podcasts: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Studio {
    public var podcasts: ElevenLabs.Path.V1.Studio.Podcasts { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Studio.Podcasts {
    public func create(
        modelId: String,
        mode: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Mode,
        source: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source,
        qualityPreset: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.QualityPreset? = nil,
        durationScale: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.DurationScale? = nil,
        language: String? = nil,
        intro: String? = nil,
        outro: String? = nil,
        instructionsPrompt: String? = nil,
        highlights: [String]? = nil,
        callbackUrl: String? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.ApplyTextNormalization? = nil,
        safetyIdentifier: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PodcastProjectResponseModel {
        try await self.contract.v1.studio.podcasts.create(
            ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders(safetyIdentifier: safetyIdentifier),
            ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create(
                modelId: modelId,
                mode: mode,
                source: source,
                qualityPreset: qualityPreset,
                durationScale: durationScale,
                language: language,
                intro: intro,
                outro: outro,
                instructionsPrompt: instructionsPrompt,
                highlights: highlights,
                callbackUrl: callbackUrl,
                applyTextNormalization: applyTextNormalization
            )
        )
    }
}
