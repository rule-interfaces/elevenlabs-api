public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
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

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextToVoice: TextToVoice.Interface, Sendable {
        public protocol Interface {
            var createPreviews: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews { get }
            var design: ElevenLabsContracts3.V1.TextToVoice.Design { get }
            var stream: ElevenLabsContracts3.V1.TextToVoice.Stream { get }
            func create(_ request: ElevenLabsContracts3.V1.TextToVoice.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceResponseModel
            func remix(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery,
                _ request: ElevenLabsContracts3.V1.TextToVoice.Request.Remix
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice: HTTP.Interface {}

extension ElevenLabsContracts3.V1.TextToVoice.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-voice"
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToVoice.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.Remix: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-voice"
        \.voiceId
        "remix"
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToVoice.Request.Remix.self)
    }
}

extension ElevenLabsContracts3.V1.TextToVoice {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.TextToVoice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var voiceName: String
        public var voiceDescription: String
        public var generatedVoiceId: String
        public var labels: [String: String]?
        public var playedNotSelectedVoiceIds: [String]?

        public init(voiceName: String, voiceDescription: String, generatedVoiceId: String, labels: [String: String]? = nil, playedNotSelectedVoiceIds: [String]? = nil) {
            self.voiceName = voiceName
            self.voiceDescription = voiceDescription
            self.generatedVoiceId = generatedVoiceId
            self.labels = labels
            self.playedNotSelectedVoiceIds = playedNotSelectedVoiceIds
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemixQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.OutputFormat?

        public init(outputFormat: ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.OutputFormat? = nil) {
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remix: Hashable, Sendable, JSON.Coded {
        public var voiceDescription: String
        public var text: String?
        public var autoGenerateText: Bool?
        public var loudness: Double?
        public var seed: Int64?
        public var guidanceScale: Double?
        public var streamPreviews: Bool?
        public var remixingSessionId: String?
        public var remixingSessionIterationId: String?
        public var promptStrength: Double?
        public var modelId: ElevenLabsContracts3.V1.TextToVoice.Request.Remix.ModelId?

        public init(
            voiceDescription: String,
            text: String? = nil,
            autoGenerateText: Bool? = nil,
            loudness: Double? = nil,
            seed: Int64? = nil,
            guidanceScale: Double? = nil,
            streamPreviews: Bool? = nil,
            remixingSessionId: String? = nil,
            remixingSessionIterationId: String? = nil,
            promptStrength: Double? = nil,
            modelId: ElevenLabsContracts3.V1.TextToVoice.Request.Remix.ModelId? = nil
        ) {
            self.voiceDescription = voiceDescription
            self.text = text
            self.autoGenerateText = autoGenerateText
            self.loudness = loudness
            self.seed = seed
            self.guidanceScale = guidanceScale
            self.streamPreviews = streamPreviews
            self.remixingSessionId = remixingSessionId
            self.remixingSessionIterationId = remixingSessionIterationId
            self.promptStrength = promptStrength
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.TextToVoice.Request.RemixQuery {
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

extension ElevenLabsContracts3.V1.TextToVoice.Request.Remix.ModelId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eleven_ttv_v3": .elevenTtvV3
            case "eleven_ttv_v4": .elevenTtvV4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevenTtvV3: "eleven_ttv_v3"
        case .elevenTtvV4: "eleven_ttv_v4"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.TextToVoice.Request.Remix {
    public enum ModelId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenTtvV3
        case elevenTtvV4
        case other(String)
    }
}
