import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Products.Stock {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Adjust: Adjust.Interface, Sendable {
        public protocol Interface {
            func create(
                productId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/products"
        \.productId
        "stock/adjust"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var delta: Int64

        public init(locationId: String, delta: Int64) {
            self.locationId = locationId
            self.delta = delta
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
