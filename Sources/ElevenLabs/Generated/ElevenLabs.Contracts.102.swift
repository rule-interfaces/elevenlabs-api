public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1 {
    public struct Music: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var music: ElevenLabs.Path.V1.Music { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music {
    public func create(
        outputFormat: ElevenLabsContracts4.V1.Music.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        respectSectionsDurations: Bool? = nil,
        storeForInpainting: Bool? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.create(
            ElevenLabsContracts4.V1.Music.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Request.Create(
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
                signWithC2pa: signWithC2pa
            )
        ).body
    }

    public func createReply(
        outputFormat: ElevenLabsContracts4.V1.Music.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        respectSectionsDurations: Bool? = nil,
        storeForInpainting: Bool? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.create(
            ElevenLabsContracts4.V1.Music.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Request.Create(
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
                signWithC2pa: signWithC2pa
            )
        )
    }
}
