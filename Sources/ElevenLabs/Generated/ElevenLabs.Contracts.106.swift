public import Async_Sequence
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension ElevenLabs.Path.V1.Music.Detailed {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music.Detailed {
    public var stream: ElevenLabs.Path.V1.Music.Detailed.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Detailed.Stream {
    public func create(
        outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        storeForInpainting: Bool? = nil,
        withTimestamps: Bool? = nil,
        withWaveformVisual: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<JSON, ElevenLabs.Failure> {
        try await self.contract.v1.music.detailed.stream.create(
            ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create(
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
                storeForInpainting: storeForInpainting,
                withTimestamps: withTimestamps,
                withWaveformVisual: withWaveformVisual
            )
        ).body
    }

    public func createReply(
        outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        storeForInpainting: Bool? = nil,
        withTimestamps: Bool? = nil,
        withWaveformVisual: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Detailed.Stream.Reply.CreateHeaders, Async.Sequence.Witness<JSON, ElevenLabs.Failure>> {
        try await self.contract.v1.music.detailed.stream.create(
            ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create(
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
                storeForInpainting: storeForInpainting,
                withTimestamps: withTimestamps,
                withWaveformVisual: withWaveformVisual
            )
        )
    }
}
