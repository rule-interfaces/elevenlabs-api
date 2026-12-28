public import Byte
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextToSpeech: TextToSpeech.Interface, Sendable {
        public protocol Interface {
            var stream: ElevenLabsContracts3.V1.TextToSpeech.Stream { get }
            func convert(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery,
                _ request: ElevenLabsContracts3.V1.TextToSpeech.Request.Convert
            ) async throws(ElevenLabs.Failure) -> [Byte]
            func withTimestamps(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery,
                _ request: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioWithTimestampsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech: HTTP.Interface {}

extension ElevenLabsContracts3.V1.TextToSpeech.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-speech"
        \.voiceId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.WithTimestamps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-speech"
        \.voiceId
        "with-timestamps"
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.self)
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConvertQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?
        public var optimizeStreamingLatency: Int64?
        public var outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.OutputFormat?

        public init(enableLogging: Bool? = nil, optimizeStreamingLatency: Int64? = nil, outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.OutputFormat? = nil) {
            self.enableLogging = enableLogging
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Convert: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var modelId: String?
        public var languageCode: String?
        public var voiceSettings: ElevenLabs.VoiceSettingsResponseModel?
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]?
        public var seed: Int64?
        public var previousText: String?
        public var nextText: String?
        public var previousRequestIds: [String]?
        public var nextRequestIds: [String]?
        public var usePvcAsIvc: Bool?
        public var applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.ApplyTextNormalization?
        public var applyLanguageTextNormalization: Bool?
        public var audioEffects: ElevenLabs.EffectsSpecInput?

        public init(
            text: String,
            modelId: String? = nil,
            languageCode: String? = nil,
            voiceSettings: ElevenLabs.VoiceSettingsResponseModel? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
            seed: Int64? = nil,
            previousText: String? = nil,
            nextText: String? = nil,
            previousRequestIds: [String]? = nil,
            nextRequestIds: [String]? = nil,
            usePvcAsIvc: Bool? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.ApplyTextNormalization? = nil,
            applyLanguageTextNormalization: Bool? = nil,
            audioEffects: ElevenLabs.EffectsSpecInput? = nil
        ) {
            self.text = text
            self.modelId = modelId
            self.languageCode = languageCode
            self.voiceSettings = voiceSettings
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.seed = seed
            self.previousText = previousText
            self.nextText = nextText
            self.previousRequestIds = previousRequestIds
            self.nextRequestIds = nextRequestIds
            self.usePvcAsIvc = usePvcAsIvc
            self.applyTextNormalization = applyTextNormalization
            self.applyLanguageTextNormalization = applyLanguageTextNormalization
            self.audioEffects = audioEffects
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WithTimestampsQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?
        public var optimizeStreamingLatency: Int64?
        public var outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.OutputFormat?

        public init(enableLogging: Bool? = nil, optimizeStreamingLatency: Int64? = nil, outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.OutputFormat? = nil) {
            self.enableLogging = enableLogging
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WithTimestamps: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var modelId: String?
        public var languageCode: String?
        public var voiceSettings: ElevenLabs.VoiceSettingsResponseModel?
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]?
        public var seed: Int64?
        public var previousText: String?
        public var nextText: String?
        public var previousRequestIds: [String]?
        public var nextRequestIds: [String]?
        public var usePvcAsIvc: Bool?
        public var applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.ApplyTextNormalization?
        public var applyLanguageTextNormalization: Bool?
        public var audioEffects: ElevenLabs.EffectsSpecInput?

        public init(
            text: String,
            modelId: String? = nil,
            languageCode: String? = nil,
            voiceSettings: ElevenLabs.VoiceSettingsResponseModel? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
            seed: Int64? = nil,
            previousText: String? = nil,
            nextText: String? = nil,
            previousRequestIds: [String]? = nil,
            nextRequestIds: [String]? = nil,
            usePvcAsIvc: Bool? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.ApplyTextNormalization? = nil,
            applyLanguageTextNormalization: Bool? = nil,
            audioEffects: ElevenLabs.EffectsSpecInput? = nil
        ) {
            self.text = text
            self.modelId = modelId
            self.languageCode = languageCode
            self.voiceSettings = voiceSettings
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.seed = seed
            self.previousText = previousText
            self.nextText = nextText
            self.previousRequestIds = previousRequestIds
            self.nextRequestIds = nextRequestIds
            self.usePvcAsIvc = usePvcAsIvc
            self.applyTextNormalization = applyTextNormalization
            self.applyLanguageTextNormalization = applyLanguageTextNormalization
            self.audioEffects = audioEffects
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery {
    public enum OutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alaw8000 = "alaw_8000"
        case mp32205032 = "mp3_22050_32"
        case mp32400048 = "mp3_24000_48"
        case mp344100128 = "mp3_44100_128"
        case mp344100192 = "mp3_44100_192"
        case mp34410032 = "mp3_44100_32"
        case mp34410064 = "mp3_44100_64"
        case mp34410096 = "mp3_44100_96"
        case opus48000128 = "opus_48000_128"
        case opus48000192 = "opus_48000_192"
        case opus4800032 = "opus_48000_32"
        case opus4800064 = "opus_48000_64"
        case opus4800096 = "opus_48000_96"
        case pcm16000 = "pcm_16000"
        case pcm22050 = "pcm_22050"
        case pcm24000 = "pcm_24000"
        case pcm32000 = "pcm_32000"
        case pcm44100 = "pcm_44100"
        case pcm48000 = "pcm_48000"
        case pcm8000 = "pcm_8000"
        case ulaw8000 = "ulaw_8000"
        case wav16000 = "wav_16000"
        case wav22050 = "wav_22050"
        case wav24000 = "wav_24000"
        case wav32000 = "wav_32000"
        case wav44100 = "wav_44100"
        case wav48000 = "wav_48000"
        case wav8000 = "wav_8000"
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.ApplyTextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.Convert {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case other(String)
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery {
    public enum OutputFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alaw8000 = "alaw_8000"
        case mp32205032 = "mp3_22050_32"
        case mp32400048 = "mp3_24000_48"
        case mp344100128 = "mp3_44100_128"
        case mp344100192 = "mp3_44100_192"
        case mp34410032 = "mp3_44100_32"
        case mp34410064 = "mp3_44100_64"
        case mp34410096 = "mp3_44100_96"
        case opus48000128 = "opus_48000_128"
        case opus48000192 = "opus_48000_192"
        case opus4800032 = "opus_48000_32"
        case opus4800064 = "opus_48000_64"
        case opus4800096 = "opus_48000_96"
        case pcm16000 = "pcm_16000"
        case pcm22050 = "pcm_22050"
        case pcm24000 = "pcm_24000"
        case pcm32000 = "pcm_32000"
        case pcm44100 = "pcm_44100"
        case pcm48000 = "pcm_48000"
        case pcm8000 = "pcm_8000"
        case ulaw8000 = "ulaw_8000"
        case wav16000 = "wav_16000"
        case wav22050 = "wav_22050"
        case wav24000 = "wav_24000"
        case wav32000 = "wav_32000"
        case wav44100 = "wav_44100"
        case wav48000 = "wav_48000"
        case wav8000 = "wav_8000"
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.ApplyTextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case other(String)
    }
}
