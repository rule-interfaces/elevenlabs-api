public import Byte
import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Music {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detailed: Detailed.Interface, Sendable {
        public protocol Interface {
            var stream: ElevenLabsContracts4.V1.Music.Detailed.Stream { get }
            func create(
                _ query: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.Music.Detailed.Request.Create
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders, [Byte]>
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.Detailed.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/detailed"
        HTTP.Query.form(ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts4.V1.Music.Detailed.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders>, HTTP.Reply.Octets>, ElevenLabs.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders.self), HTTP.Reply.Octets()), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat?
        public var enableLogging: Bool?

        public init(outputFormat: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat? = nil, enableLogging: Bool? = nil) {
            self.outputFormat = outputFormat
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String?
        public var generationMode: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.GenerationMode?
        public var musicPrompt: ElevenLabs.MusicPrompt?
        public var lyricsText: String?
        public var compositionPlan: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.CompositionPlan?
        public var musicLengthMs: Int64?
        public var modelId: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelId?
        public var seed: Int64?
        public var forceInstrumental: Bool?
        public var finetuneId: String?
        public var finetuneStrength: Double?
        public var usePhoneticNames: Bool?
        public var respectSectionsDurations: Bool?
        public var storeForInpainting: Bool?
        public var withTimestamps: Bool?
        public var withWaveformVisual: Bool?
        public var signWithC2pa: Bool?
        public var modelStylePrefix: ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelStylePrefix?

        public init(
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
        ) {
            self.prompt = prompt
            self.generationMode = generationMode
            self.musicPrompt = musicPrompt
            self.lyricsText = lyricsText
            self.compositionPlan = compositionPlan
            self.musicLengthMs = musicLengthMs
            self.modelId = modelId
            self.seed = seed
            self.forceInstrumental = forceInstrumental
            self.finetuneId = finetuneId
            self.finetuneStrength = finetuneStrength
            self.usePhoneticNames = usePhoneticNames
            self.respectSectionsDurations = respectSectionsDurations
            self.storeForInpainting = storeForInpainting
            self.withTimestamps = withTimestamps
            self.withWaveformVisual = withWaveformVisual
            self.signWithC2pa = signWithC2pa
            self.modelStylePrefix = modelStylePrefix
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.Music.Detailed.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var songId: String?

        public init(songId: String? = nil) {
            self.songId = songId
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery {
    public enum OutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case mp348000128 = "mp3_48000_128"
        case mp348000192 = "mp3_48000_192"
        case mp348000240 = "mp3_48000_240"
        case mp348000320 = "mp3_48000_320"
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

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create.GenerationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "track": .track
            case "loop": .loop
            case "ambience": .ambience
            case "video_to_music": .videoToMusic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .track: "track"
        case .loop: "loop"
        case .ambience: "ambience"
        case .videoToMusic: "video_to_music"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create.CompositionPlan {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["positive_global_styles", "negative_global_styles", "sections"]) { return .musicPrompt(try ElevenLabs.MusicPrompt.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["chunks"]) { return .compositionPlan(try ElevenLabs.CompositionPlan.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .musicPrompt(let value): try ElevenLabs.MusicPrompt.coder.json(value)
                case .compositionPlan(let value): try ElevenLabs.CompositionPlan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "music_v1": .musicV1
            case "music_v2": .musicV2
            case "music_v2_5": .musicV25
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .musicV1: "music_v1"
        case .musicV2: "music_v2"
        case .musicV25: "music_v2_5"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create.ModelStylePrefix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "music": .music
            case "sfx": .sfx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .music: "music"
        case .sfx: "sfx"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create {
    public enum GenerationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case track
        case loop
        case ambience
        case videoToMusic
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create {
    public enum CompositionPlan: Hashable, Sendable, JSON.Coded {
        indirect case musicPrompt(ElevenLabs.MusicPrompt)
        indirect case compositionPlan(ElevenLabs.CompositionPlan)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create {
    public enum ModelId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case musicV1
        case musicV2
        case musicV25
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Request.Create {
    public enum ModelStylePrefix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case music
        case sfx
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders {
    public static var names: [String] { ["song-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(songId: values.songId)
    }

    public var values: Values { .init(songId: songId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("song-id")
        public var songId: String?

        public init(songId: String? = nil) {
            self.songId = songId
        }
    }
}
