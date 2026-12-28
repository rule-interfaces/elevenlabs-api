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
import JSON

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForcedAlignment: ForcedAlignment.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.ForcedAlignment.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ForcedAlignmentResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.ForcedAlignment: HTTP.Interface {}

extension ElevenLabsContracts4.V1.ForcedAlignment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/forced-alignment"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.ForcedAlignment.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.ForcedAlignment {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.ForcedAlignment.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var text: String

        public init(file: HTTP.Body.Multipart.File, text: String) {
            self.file = file
            self.text = text
        }
    }
}

extension ElevenLabsContracts4.V1.ForcedAlignment.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, text: values.text)
    }

    public var values: Values { .init(text: text) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts4.V1.ForcedAlignment.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}
