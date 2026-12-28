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

extension ElevenLabsContracts5.V1.Reception.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stock: Stock.Interface, Sendable {
        public protocol Interface {
            var adjust: ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust { get }
            func update(
                productId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Products.Stock.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/products"
        \.productId
        "stock"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Products.Stock.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var onHand: Int64
        public var expectedOnHand: Int64

        public init(locationId: String, onHand: Int64, expectedOnHand: Int64) {
            self.locationId = locationId
            self.onHand = onHand
            self.expectedOnHand = expectedOnHand
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
