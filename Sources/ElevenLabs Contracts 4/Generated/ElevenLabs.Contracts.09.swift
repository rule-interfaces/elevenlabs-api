public import ElevenLabs_Types
public import ElevenLabs_Types_1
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

extension ElevenLabsContracts4.V1.PronunciationDictionaries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddFromFile: AddFromFile.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddPronunciationDictionaryResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile: HTTP.Interface {}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pronunciation-dictionaries/add-from-file"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var file: HTTP.Body.Multipart.File?
        public var description: String?
        public var workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess?

        public init(
            name: String,
            file: HTTP.Body.Multipart.File? = nil,
            description: String? = nil,
            workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess? = nil
        ) {
            self.name = name
            self.file = file
            self.description = description
            self.workspaceAccess = workspaceAccess
        }
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values {
    public enum WorkspaceAccess: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(name: values.name, file: files["file"]?.first, description: values.description, workspaceAccess: values.workspaceAccess)
    }

    public var values: Values { .init(name: name, description: description, workspaceAccess: workspaceAccess) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess?

        public init(name: String, description: String? = nil, workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess? = nil) {
            self.name = name
            self.description = description
            self.workspaceAccess = workspaceAccess
        }
    }
}
