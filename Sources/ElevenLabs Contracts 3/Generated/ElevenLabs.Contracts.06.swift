public import Async_Sequence
public import Byte
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts3.V1.AudioIsolation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure>
        }
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Create: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio-isolation/stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Body.multipart(ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "audio", subtype: "mpeg")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var audio: HTTP.Body.Multipart.File
        public var fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat?

        public init(audio: HTTP.Body.Multipart.File, fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat? = nil) {
            self.audio = audio
            self.fileFormat = fileFormat
        }
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values {
    public enum FileFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcmS16le16 = "pcm_s16le_16"
        case other
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let audio = files["audio"]?.first else { return nil }
        self.init(audio: audio, fileFormat: values.fileFormat)
    }

    public var values: Values { .init(fileFormat: fileFormat) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["audio"] = [audio]
        return parts
    }
}

extension ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat?

        public init(fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat? = nil) {
            self.fileFormat = fileFormat
        }
    }
}
