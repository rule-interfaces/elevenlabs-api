public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct Detailed: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var detailed: ElevenLabs.Path.V1.Music.Detailed { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Detailed {
    public func create(
        outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        respectSectionsDurations: Bool? = nil,
        storeForInpainting: Bool? = nil,
        withTimestamps: Bool? = nil,
        withWaveformVisual: Bool? = nil,
        signWithC2pa: Bool? = nil,
        modelStylePrefix: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelStylePrefix? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.detailed.create(
            ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Detailed.Request.Create(
                prompt: prompt,
                generationMode: generationMode,
                musicPrompt: musicPrompt,
                lyricsText: lyricsText,
                compositionPlan: compositionPlan,
                musicLengthMs: musicLengthMs,
                modelId: modelId,
                seed: seed,
                forceInstrumental: forceInstrumental,
                finetuneId: finetuneId,
                finetuneStrength: finetuneStrength,
                usePhoneticNames: usePhoneticNames,
                respectSectionsDurations: respectSectionsDurations,
                storeForInpainting: storeForInpainting,
                withTimestamps: withTimestamps,
                withWaveformVisual: withWaveformVisual,
                signWithC2pa: signWithC2pa,
                modelStylePrefix: modelStylePrefix
            )
        ).body
    }

    public func createReply(
        outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        respectSectionsDurations: Bool? = nil,
        storeForInpainting: Bool? = nil,
        withTimestamps: Bool? = nil,
        withWaveformVisual: Bool? = nil,
        signWithC2pa: Bool? = nil,
        modelStylePrefix: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelStylePrefix? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.detailed.create(
            ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Detailed.Request.Create(
                prompt: prompt,
                generationMode: generationMode,
                musicPrompt: musicPrompt,
                lyricsText: lyricsText,
                compositionPlan: compositionPlan,
                musicLengthMs: musicLengthMs,
                modelId: modelId,
                seed: seed,
                forceInstrumental: forceInstrumental,
                finetuneId: finetuneId,
                finetuneStrength: finetuneStrength,
                usePhoneticNames: usePhoneticNames,
                respectSectionsDurations: respectSectionsDurations,
                storeForInpainting: storeForInpainting,
                withTimestamps: withTimestamps,
                withWaveformVisual: withWaveformVisual,
                signWithC2pa: signWithC2pa,
                modelStylePrefix: modelStylePrefix
            )
        )
    }
}
