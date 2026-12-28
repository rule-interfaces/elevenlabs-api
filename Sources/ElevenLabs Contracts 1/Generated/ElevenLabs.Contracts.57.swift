public import Byte
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(conversationId: String, fileId: String) async throws(ElevenLabs.Failure) -> [Byte]
            func delete(conversationId: String, fileId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIFileUploadResponseModel
            func create(
                conversationId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIFileUploadResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        \.conversationId
        "files"
        \.fileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/conversations"
        \.conversationId
        "files"
        \.fileId
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "files"
        HTTP.Body.multipart(ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create {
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

extension ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
