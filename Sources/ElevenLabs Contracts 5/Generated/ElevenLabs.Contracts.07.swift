public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts5.V1.Assets.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.AssetListResponse
            func create(_ request: ElevenLabsContracts5.V1.Assets.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AssetResponse
            func get(assetId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AssetResponse
            func delete(assetId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts5.V1.Assets: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/assets"
        HTTP.Query.form(ElevenLabsContracts5.V1.Assets.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/assets"
        HTTP.Body.multipart(ElevenLabsContracts5.V1.Assets.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/assets"
        \.assetId
    }
}

extension ElevenLabsContracts5.V1.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/assets"
        \.assetId
    }
}

extension ElevenLabsContracts5.V1.Assets {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var search: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil, search: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.search = search
        }
    }
}

extension ElevenLabsContracts5.V1.Assets.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var asset: HTTP.Body.Multipart.File
        public var name: String

        public init(asset: HTTP.Body.Multipart.File, name: String) {
            self.asset = asset
            self.name = name
        }
    }
}

extension ElevenLabsContracts5.V1.Assets.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let asset = files["asset"]?.first else { return nil }
        self.init(asset: asset, name: values.name)
    }

    public var values: Values { .init(name: name) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["asset"] = [asset]
        return parts
    }
}

extension ElevenLabsContracts5.V1.Assets.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
