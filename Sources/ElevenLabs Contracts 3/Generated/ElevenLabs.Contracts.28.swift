public import Async_Sequence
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
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.TextToSpeech {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var withTimestamps: ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps { get }
            func callAsFunction(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery,
                _ request: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction
            ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure>
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream: HTTP.Interface {}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.Run: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-speech"
        \.voiceId
        "stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "audio", subtype: "mpeg")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream {
    public enum RequestValues {}
}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?
        public var optimizeStreamingLatency: Int64?
        public var outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.OutputFormat?

        public init(
            enableLogging: Bool? = nil,
            optimizeStreamingLatency: Int64? = nil,
            outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.OutputFormat? = nil
        ) {
            self.enableLogging = enableLogging
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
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
        public var applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.ApplyTextNormalization?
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
            applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.ApplyTextNormalization? = nil,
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

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery {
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

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.ApplyTextNormalization {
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

extension ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case other(String)
    }
}
