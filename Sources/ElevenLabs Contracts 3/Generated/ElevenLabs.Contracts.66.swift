public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts3.V1.Dubbing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            func get(
                dubbingId: String,
                languageCode: String,
                _ query: ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts3.V1.Dubbing.Transcript.Reply.Get
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/dubbing/project/{}/language", "v1/dubbing/project/{}/transcript")
        "v1/dubbing"
        \.dubbingId
        "transcript"
        \.languageCode
        HTTP.Query.form(ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var formatType: ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.FormatType?

        public init(formatType: ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.FormatType? = nil) {
            self.formatType = formatType
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript {
    public enum Reply {}
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case dubbingTranscriptResponseModel(ElevenLabs.DubbingTranscriptResponseModel)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.FormatType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery {
    public enum FormatType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case srt
        case webvtt
        case json
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcript.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["language", "utterances"]) { return .dubbingTranscriptResponseModel(try ElevenLabs.DubbingTranscriptResponseModel.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dubbingTranscriptResponseModel(let value): try ElevenLabs.DubbingTranscriptResponseModel.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
