public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct VideoToMusic: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var videoToMusic: ElevenLabs.Path.V1.Music.VideoToMusic { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.VideoToMusic {
    public func create(
        outputFormat: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        videos: [HTTP.Body.Multipart.File] = [],
        description: String? = nil,
        tags: [String]? = nil,
        modelId: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId? = nil,
        addSfx: Bool? = nil,
        separateTracks: Bool? = nil,
        useAudioAsReference: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.videoToMusic.create(
            ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create(
                videos: videos,
                description: description,
                tags: tags,
                modelId: modelId,
                addSfx: addSfx,
                separateTracks: separateTracks,
                useAudioAsReference: useAudioAsReference,
                finetuneId: finetuneId,
                finetuneStrength: finetuneStrength,
                signWithC2pa: signWithC2pa
            )
        ).body
    }

    public func createReply(
        outputFormat: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        videos: [HTTP.Body.Multipart.File] = [],
        description: String? = nil,
        tags: [String]? = nil,
        modelId: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId? = nil,
        addSfx: Bool? = nil,
        separateTracks: Bool? = nil,
        useAudioAsReference: Bool? = nil,
        finetuneId: String? = nil,
        finetuneStrength: Double? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.videoToMusic.create(
            ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create(
                videos: videos,
                description: description,
                tags: tags,
                modelId: modelId,
                addSfx: addSfx,
                separateTracks: separateTracks,
                useAudioAsReference: useAudioAsReference,
                finetuneId: finetuneId,
                finetuneStrength: finetuneStrength,
                signWithC2pa: signWithC2pa
            )
        )
    }
}
