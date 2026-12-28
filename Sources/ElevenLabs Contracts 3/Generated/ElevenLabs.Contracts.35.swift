public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.TextToVoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreatePreviews: CreatePreviews.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery,
                _ request: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews: HTTP.Interface {}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-voice/create-previews"
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.OutputFormat?

        public init(outputFormat: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.OutputFormat? = nil) {
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var voiceDescription: String
        public var text: String?
        public var autoGenerateText: Bool?
        public var loudness: Double?
        public var quality: Double?
        public var seed: Int64?
        public var guidanceScale: Double?
        public var shouldEnhance: Bool?

        public init(
            voiceDescription: String,
            text: String? = nil,
            autoGenerateText: Bool? = nil,
            loudness: Double? = nil,
            quality: Double? = nil,
            seed: Int64? = nil,
            guidanceScale: Double? = nil,
            shouldEnhance: Bool? = nil
        ) {
            self.voiceDescription = voiceDescription
            self.text = text
            self.autoGenerateText = autoGenerateText
            self.loudness = loudness
            self.quality = quality
            self.seed = seed
            self.guidanceScale = guidanceScale
            self.shouldEnhance = shouldEnhance
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery {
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
