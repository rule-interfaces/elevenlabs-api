public import Async_Sequence
public import Byte
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VoiceChanger: VoiceChanger.Interface, Sendable {
        public protocol Interface {
            func convert(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery,
                _ request: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert
            ) async throws(ElevenLabs.Failure) -> [Byte]
            func stream(
                voiceId: String,
                _ query: ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery,
                _ request: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream
            ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure>
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger: HTTP.Interface {}

extension ElevenLabsContracts3.V1.VoiceChanger.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voice-changer"
        \.voiceId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Stream: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voice-changer"
        \.voiceId
        "stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "audio", subtype: "mpeg")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension ElevenLabsContracts3.V1.VoiceChanger {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConvertQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?
        public var optimizeStreamingLatency: Int64?
        public var outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.OutputFormat?

        public init(enableLogging: Bool? = nil, optimizeStreamingLatency: Int64? = nil, outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.OutputFormat? = nil) {
            self.enableLogging = enableLogging
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request {
    public struct Convert: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var audio: HTTP.Body.Multipart.File
        public var modelId: String?
        public var voiceSettings: String?
        public var seed: Int64?
        public var removeBackgroundNoise: Bool?
        public var fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat?
        public var voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode?
        public var pitchShiftSemitones: Double?
        public var accentStrength: Double?
        public var melodyStrength: Double?
        public var cadenceStrength: Double?
        public var targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent?

        public init(
            audio: HTTP.Body.Multipart.File,
            modelId: String? = nil,
            voiceSettings: String? = nil,
            seed: Int64? = nil,
            removeBackgroundNoise: Bool? = nil,
            fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat? = nil,
            voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode? = nil,
            pitchShiftSemitones: Double? = nil,
            accentStrength: Double? = nil,
            melodyStrength: Double? = nil,
            cadenceStrength: Double? = nil,
            targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent? = nil
        ) {
            self.audio = audio
            self.modelId = modelId
            self.voiceSettings = voiceSettings
            self.seed = seed
            self.removeBackgroundNoise = removeBackgroundNoise
            self.fileFormat = fileFormat
            self.voiceChangerMode = voiceChangerMode
            self.pitchShiftSemitones = pitchShiftSemitones
            self.accentStrength = accentStrength
            self.melodyStrength = melodyStrength
            self.cadenceStrength = cadenceStrength
            self.targetAccent = targetAccent
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StreamQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?
        public var optimizeStreamingLatency: Int64?
        public var outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.OutputFormat?

        public init(enableLogging: Bool? = nil, optimizeStreamingLatency: Int64? = nil, outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.OutputFormat? = nil) {
            self.enableLogging = enableLogging
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request {
    public struct Stream: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var audio: HTTP.Body.Multipart.File
        public var modelId: String?
        public var voiceSettings: String?
        public var seed: Int64?
        public var removeBackgroundNoise: Bool?
        public var fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat?
        public var voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode?
        public var pitchShiftSemitones: Double?
        public var accentStrength: Double?
        public var melodyStrength: Double?
        public var cadenceStrength: Double?
        public var targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent?

        public init(
            audio: HTTP.Body.Multipart.File,
            modelId: String? = nil,
            voiceSettings: String? = nil,
            seed: Int64? = nil,
            removeBackgroundNoise: Bool? = nil,
            fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat? = nil,
            voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode? = nil,
            pitchShiftSemitones: Double? = nil,
            accentStrength: Double? = nil,
            melodyStrength: Double? = nil,
            cadenceStrength: Double? = nil,
            targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent? = nil
        ) {
            self.audio = audio
            self.modelId = modelId
            self.voiceSettings = voiceSettings
            self.seed = seed
            self.removeBackgroundNoise = removeBackgroundNoise
            self.fileFormat = fileFormat
            self.voiceChangerMode = voiceChangerMode
            self.pitchShiftSemitones = pitchShiftSemitones
            self.accentStrength = accentStrength
            self.melodyStrength = melodyStrength
            self.cadenceStrength = cadenceStrength
            self.targetAccent = targetAccent
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery {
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

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values {
    public enum FileFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcmS16le16 = "pcm_s16le_16"
        case other
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values {
    public enum VoiceChangerMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case speech
        case singing
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values {
    public enum TargetAccent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case american
        case british
        case australian
        case canadian
        case indian
        case nigerian
        case scottish
        case southAfrican = "south_african"
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let audio = files["audio"]?.first else { return nil }
        self.init(
            audio: audio,
            modelId: values.modelId,
            voiceSettings: values.voiceSettings,
            seed: values.seed,
            removeBackgroundNoise: values.removeBackgroundNoise,
            fileFormat: values.fileFormat,
            voiceChangerMode: values.voiceChangerMode,
            pitchShiftSemitones: values.pitchShiftSemitones,
            accentStrength: values.accentStrength,
            melodyStrength: values.melodyStrength,
            cadenceStrength: values.cadenceStrength,
            targetAccent: values.targetAccent
        )
    }

    public var values: Values {
        .init(
            modelId: modelId,
            voiceSettings: voiceSettings,
            seed: seed,
            removeBackgroundNoise: removeBackgroundNoise,
            fileFormat: fileFormat,
            voiceChangerMode: voiceChangerMode,
            pitchShiftSemitones: pitchShiftSemitones,
            accentStrength: accentStrength,
            melodyStrength: melodyStrength,
            cadenceStrength: cadenceStrength,
            targetAccent: targetAccent
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["audio"] = [audio]
        return parts
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Convert {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var modelId: String?
        public var voiceSettings: String?
        public var seed: Int64?
        public var removeBackgroundNoise: Bool?
        public var fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat?
        public var voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode?
        public var pitchShiftSemitones: Double?
        public var accentStrength: Double?
        public var melodyStrength: Double?
        public var cadenceStrength: Double?
        public var targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent?

        public init(
            modelId: String? = nil,
            voiceSettings: String? = nil,
            seed: Int64? = nil,
            removeBackgroundNoise: Bool? = nil,
            fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat? = nil,
            voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode? = nil,
            pitchShiftSemitones: Double? = nil,
            accentStrength: Double? = nil,
            melodyStrength: Double? = nil,
            cadenceStrength: Double? = nil,
            targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent? = nil
        ) {
            self.modelId = modelId
            self.voiceSettings = voiceSettings
            self.seed = seed
            self.removeBackgroundNoise = removeBackgroundNoise
            self.fileFormat = fileFormat
            self.voiceChangerMode = voiceChangerMode
            self.pitchShiftSemitones = pitchShiftSemitones
            self.accentStrength = accentStrength
            self.melodyStrength = melodyStrength
            self.cadenceStrength = cadenceStrength
            self.targetAccent = targetAccent
        }
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery {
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

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values {
    public enum FileFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcmS16le16 = "pcm_s16le_16"
        case other
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values {
    public enum VoiceChangerMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case speech
        case singing
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values {
    public enum TargetAccent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case american
        case british
        case australian
        case canadian
        case indian
        case nigerian
        case scottish
        case southAfrican = "south_african"
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let audio = files["audio"]?.first else { return nil }
        self.init(
            audio: audio,
            modelId: values.modelId,
            voiceSettings: values.voiceSettings,
            seed: values.seed,
            removeBackgroundNoise: values.removeBackgroundNoise,
            fileFormat: values.fileFormat,
            voiceChangerMode: values.voiceChangerMode,
            pitchShiftSemitones: values.pitchShiftSemitones,
            accentStrength: values.accentStrength,
            melodyStrength: values.melodyStrength,
            cadenceStrength: values.cadenceStrength,
            targetAccent: values.targetAccent
        )
    }

    public var values: Values {
        .init(
            modelId: modelId,
            voiceSettings: voiceSettings,
            seed: seed,
            removeBackgroundNoise: removeBackgroundNoise,
            fileFormat: fileFormat,
            voiceChangerMode: voiceChangerMode,
            pitchShiftSemitones: pitchShiftSemitones,
            accentStrength: accentStrength,
            melodyStrength: melodyStrength,
            cadenceStrength: cadenceStrength,
            targetAccent: targetAccent
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["audio"] = [audio]
        return parts
    }
}

extension ElevenLabsContracts3.V1.VoiceChanger.Request.Stream {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var modelId: String?
        public var voiceSettings: String?
        public var seed: Int64?
        public var removeBackgroundNoise: Bool?
        public var fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat?
        public var voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode?
        public var pitchShiftSemitones: Double?
        public var accentStrength: Double?
        public var melodyStrength: Double?
        public var cadenceStrength: Double?
        public var targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent?

        public init(
            modelId: String? = nil,
            voiceSettings: String? = nil,
            seed: Int64? = nil,
            removeBackgroundNoise: Bool? = nil,
            fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat? = nil,
            voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode? = nil,
            pitchShiftSemitones: Double? = nil,
            accentStrength: Double? = nil,
            melodyStrength: Double? = nil,
            cadenceStrength: Double? = nil,
            targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent? = nil
        ) {
            self.modelId = modelId
            self.voiceSettings = voiceSettings
            self.seed = seed
            self.removeBackgroundNoise = removeBackgroundNoise
            self.fileFormat = fileFormat
            self.voiceChangerMode = voiceChangerMode
            self.pitchShiftSemitones = pitchShiftSemitones
            self.accentStrength = accentStrength
            self.melodyStrength = melodyStrength
            self.cadenceStrength = cadenceStrength
            self.targetAccent = targetAccent
        }
    }
}
