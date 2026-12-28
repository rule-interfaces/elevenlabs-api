public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateFile: UpdateFile.Interface, Sendable {
        public protocol Interface {
            func update(
                documentationId: String,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply.Update
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/knowledge-base"
        \.documentationId
        "update-file"
        HTTP.Body.multipart(ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case getKnowledgeBaseUrlResponseModel(ElevenLabs.GetKnowledgeBaseURLResponseModel)
        indirect case getKnowledgeBaseFileResponseModel(ElevenLabs.GetKnowledgeBaseFileResponseModel)
        indirect case getKnowledgeBaseTextResponseModel(ElevenLabs.GetKnowledgeBaseTextResponseModel)
        indirect case getKnowledgeBaseFolderResponseModel(ElevenLabs.GetKnowledgeBaseFolderResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply.Update {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("url") { return .getKnowledgeBaseUrlResponseModel(try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .getKnowledgeBaseFileResponseModel(try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .getKnowledgeBaseFolderResponseModel(try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .getKnowledgeBaseTextResponseModel(try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getKnowledgeBaseUrlResponseModel(let value): try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.json(value)
                case .getKnowledgeBaseFileResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.json(value)
                case .getKnowledgeBaseTextResponseModel(let value): try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.json(value)
                case .getKnowledgeBaseFolderResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
