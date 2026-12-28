public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct File: File.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/file"
        HTTP.Body.multipart(ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var name: String?
        public var parentFolderId: String?

        public init(file: HTTP.Body.Multipart.File, name: String? = nil, parentFolderId: String? = nil) {
            self.file = file
            self.name = name
            self.parentFolderId = parentFolderId
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, name: values.name, parentFolderId: values.parentFolderId)
    }

    public var values: Values { .init(name: name, parentFolderId: parentFolderId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var parentFolderId: String?

        public init(name: String? = nil, parentFolderId: String? = nil) {
            self.name = name
            self.parentFolderId = parentFolderId
        }
    }
}
