public import Async_Sequence
public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var stream: ElevenLabs.Path.V1.Music.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Stream {
    public func create(
        outputFormat: ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Stream.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Stream.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Stream.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        storeForInpainting: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.music.stream.create(
            ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Stream.Request.Create(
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
                storeForInpainting: storeForInpainting
            )
        ).body
    }

    public func createReply(
        outputFormat: ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        prompt: String? = nil,
        generationMode: ElevenLabsContracts4.V1.Music.Stream.Request.Create.GenerationMode? = nil,
        musicPrompt: ElevenLabs.MusicPrompt? = nil,
        lyricsText: String? = nil,
        compositionPlan: ElevenLabsContracts4.V1.Music.Stream.Request.Create.CompositionPlan? = nil,
        musicLengthMs: Int64? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Stream.Request.Create.ModelId? = nil,
        seed: Int64? = nil,
        forceInstrumental: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        usePhoneticNames: Bool? = nil,
        storeForInpainting: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Stream.Reply.CreateHeaders, Async.Sequence.Witness<[Byte], ElevenLabs.Failure>> {
        try await self.contract.v1.music.stream.create(
            ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Stream.Request.Create(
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
                storeForInpainting: storeForInpainting
            )
        )
    }
}
