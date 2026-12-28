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
    public struct StemSeparation: StemSeparation.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders, [Byte]>
        }
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/stem-separation"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Query.form(ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders>, HTTP.Reply.Octets>, ElevenLabs.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "zip")),
            or: ElevenLabs.Failure.refusal
        )
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat?
        public var enableLogging: Bool?

        public init(outputFormat: ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat? = nil, enableLogging: Bool? = nil) {
            self.outputFormat = outputFormat
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId?
        public var signWithC2pa: Bool?

        public init(file: HTTP.Body.Multipart.File, stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId? = nil, signWithC2pa: Bool? = nil) {
            self.file = file
            self.stemVariationId = stemVariationId
            self.signWithC2pa = signWithC2pa
        }
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery {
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

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values {
    public enum StemVariationId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twoStemsV1 = "two_stems_v1"
        case sixStemsV1 = "six_stems_v1"
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, stemVariationId: values.stemVariationId, signWithC2pa: values.signWithC2pa)
    }

    public var values: Values { .init(stemVariationId: stemVariationId, signWithC2pa: signWithC2pa) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId?
        public var signWithC2pa: Bool?

        public init(stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId? = nil, signWithC2pa: Bool? = nil) {
            self.stemVariationId = stemVariationId
            self.signWithC2pa = signWithC2pa
        }
    }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders {
    public static var names: [String] { ["Content-Disposition"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition)
    }

    public var values: Values { .init(contentDisposition: contentDisposition) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}
