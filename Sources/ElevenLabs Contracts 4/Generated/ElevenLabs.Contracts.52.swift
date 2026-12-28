public import Byte
import Coder_Macros
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts4.V1.Music {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VideoToMusic: VideoToMusic.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders, [Byte]>
        }
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/video-to-music"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Query.form(ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders>, HTTP.Reply.Octets>, ElevenLabs.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "zip")),
            or: ElevenLabs.Failure.refusal
        )
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat?
        public var enableLogging: Bool?

        public init(outputFormat: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat? = nil, enableLogging: Bool? = nil) {
            self.outputFormat = outputFormat
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var videos: [HTTP.Body.Multipart.File]
        public var description: String?
        public var tags: [String]?
        public var modelId: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId?
        public var addSfx: Bool?
        public var separateTracks: Bool?
        public var useAudioAsReference: Bool?
        public var finetuneId: String?
        public var finetuneStrength: Double?
        public var signWithC2pa: Bool?

        public init(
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
        ) {
            self.videos = videos
            self.description = description
            self.tags = tags
            self.modelId = modelId
            self.addSfx = addSfx
            self.separateTracks = separateTracks
            self.useAudioAsReference = useAudioAsReference
            self.finetuneId = finetuneId
            self.finetuneStrength = finetuneStrength
            self.signWithC2pa = signWithC2pa
        }
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var songId: String?

        public init(songId: String? = nil) {
            self.songId = songId
        }
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery {
    public enum OutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mp32205032 = "mp3_22050_32"
        case mp32400048 = "mp3_24000_48"
        case mp34410032 = "mp3_44100_32"
        case mp34410064 = "mp3_44100_64"
        case mp34410096 = "mp3_44100_96"
        case mp344100128 = "mp3_44100_128"
        case mp344100192 = "mp3_44100_192"
        case pcm8000 = "pcm_8000"
        case pcm16000 = "pcm_16000"
        case pcm22050 = "pcm_22050"
        case pcm24000 = "pcm_24000"
        case pcm32000 = "pcm_32000"
        case pcm44100 = "pcm_44100"
        case pcm48000 = "pcm_48000"
        case ulaw8000 = "ulaw_8000"
        case alaw8000 = "alaw_8000"
        case opus4800032 = "opus_48000_32"
        case opus4800064 = "opus_48000_64"
        case opus4800096 = "opus_48000_96"
        case opus48000128 = "opus_48000_128"
        case opus48000192 = "opus_48000_192"
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values {
    public enum ModelId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case musicV1 = "music_v1"
        case musicV2 = "music_v2"
        case musicV25 = "music_v2_5"
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            videos: files["videos"] ?? [],
            description: values.description,
            tags: values.tags,
            modelId: values.modelId,
            addSfx: values.addSfx,
            separateTracks: values.separateTracks,
            useAudioAsReference: values.useAudioAsReference,
            finetuneId: values.finetuneId,
            finetuneStrength: values.finetuneStrength,
            signWithC2pa: values.signWithC2pa
        )
    }

    public var values: Values {
        .init(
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
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !videos.isEmpty { parts["videos"] = videos }
        return parts
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var tags: [String]?
        public var modelId: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId?
        public var addSfx: Bool?
        public var separateTracks: Bool?
        public var useAudioAsReference: Bool?
        public var finetuneId: String?
        public var finetuneStrength: Double?
        public var signWithC2pa: Bool?

        public init(
            description: String? = nil,
            tags: [String]? = nil,
            modelId: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create.Values.ModelId? = nil,
            addSfx: Bool? = nil,
            separateTracks: Bool? = nil,
            useAudioAsReference: Bool? = nil,
            finetuneId: String? = nil,
            finetuneStrength: Double? = nil,
            signWithC2pa: Bool? = nil
        ) {
            self.description = description
            self.tags = tags
            self.modelId = modelId
            self.addSfx = addSfx
            self.separateTracks = separateTracks
            self.useAudioAsReference = useAudioAsReference
            self.finetuneId = finetuneId
            self.finetuneStrength = finetuneStrength
            self.signWithC2pa = signWithC2pa
        }
    }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders {
    public static var names: [String] { ["song-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(songId: values.songId)
    }

    public var values: Values { .init(songId: songId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("song-id")
        public var songId: String?

        public init(songId: String? = nil) {
            self.songId = songId
        }
    }
}
