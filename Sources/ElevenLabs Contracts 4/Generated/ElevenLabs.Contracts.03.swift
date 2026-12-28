public import ElevenLabs_Types
public import ElevenLabs_Types_4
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

extension ElevenLabsContracts4.V1.ContentProvenance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermark: Watermark.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WatermarkCheck
        }
    }
}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark: HTTP.Interface {}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/content-provenance/watermark"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var version: String?

        public init(file: HTTP.Body.Multipart.File, version: String? = nil) {
            self.file = file
            self.version = version
        }
    }
}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, version: values.version)
    }

    public var values: Values { .init(version: version) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}
