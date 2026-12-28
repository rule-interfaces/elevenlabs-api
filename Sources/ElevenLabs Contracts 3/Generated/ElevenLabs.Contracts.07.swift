public import Byte
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AudioIsolation: AudioIsolation.Interface, Sendable {
        public protocol Interface {
            var history: ElevenLabsContracts3.V1.AudioIsolation.History { get }
            var stream: ElevenLabsContracts3.V1.AudioIsolation.Stream { get }
            func create(_ request: ElevenLabsContracts3.V1.AudioIsolation.Request.Create) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioIsolation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio-isolation"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Body.multipart(ElevenLabsContracts3.V1.AudioIsolation.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.AudioIsolation.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var audio: HTTP.Body.Multipart.File
        public var fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat?
        public var previewB64: String?

        public init(audio: HTTP.Body.Multipart.File, fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat? = nil, previewB64: String? = nil) {
            self.audio = audio
            self.fileFormat = fileFormat
            self.previewB64 = previewB64
        }
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values {
    public enum FileFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcmS16le16 = "pcm_s16le_16"
        case other
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let audio = files["audio"]?.first else { return nil }
        self.init(audio: audio, fileFormat: values.fileFormat, previewB64: values.previewB64)
    }

    public var values: Values { .init(fileFormat: fileFormat, previewB64: previewB64) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["audio"] = [audio]
        return parts
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat?
        public var previewB64: String?

        public init(fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat? = nil, previewB64: String? = nil) {
            self.fileFormat = fileFormat
            self.previewB64 = previewB64
        }
    }
}
