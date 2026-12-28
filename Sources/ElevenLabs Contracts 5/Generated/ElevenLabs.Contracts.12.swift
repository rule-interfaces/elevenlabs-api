import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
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

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var stock: ElevenLabsContracts5.V1.Reception.Products.Stock { get }
            func list(
                _ query: ElevenLabsContracts5.V1.Reception.Products.Request.ListQuery,
                _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders
            ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionProduct]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Products.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct
            func get(productId: String, _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct
            func replace(
                productId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Products.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct
            func delete(productId: String, _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/products"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Products.Request.ListQuery.self)
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/products"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Products.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/products"
        \.productId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/products"
        \.productId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Products.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/products"
        \.productId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var group: String?
        public var isActive: Bool?

        public init(group: String? = nil, isActive: Bool? = nil) {
            self.group = group
            self.isActive = isActive
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Create.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var price: Double?
        public var isActive: Bool?
        public var orderable: Bool?
        public var allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Create.AllowedFulfillmentTypes]?
        public var locationIds: [String]?
        public var trackQuantity: Bool?

        public init(
            name: String,
            pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Create.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            price: Double? = nil,
            isActive: Bool? = nil,
            orderable: Bool? = nil,
            allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Create.AllowedFulfillmentTypes]? = nil,
            locationIds: [String]? = nil,
            trackQuantity: Bool? = nil
        ) {
            self.name = name
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.price = price
            self.isActive = isActive
            self.orderable = orderable
            self.allowedFulfillmentTypes = allowedFulfillmentTypes
            self.locationIds = locationIds
            self.trackQuantity = trackQuantity
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Replace.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var name: String?
        public var description: String?
        public var price: Double?
        public var isActive: Bool?
        public var orderable: Bool?
        public var allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Replace.AllowedFulfillmentTypes]?
        public var locationIds: [String]?
        public var trackQuantity: Bool?

        public init(
            pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Replace.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            price: Double? = nil,
            isActive: Bool? = nil,
            orderable: Bool? = nil,
            allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Replace.AllowedFulfillmentTypes]? = nil,
            locationIds: [String]? = nil,
            trackQuantity: Bool? = nil
        ) {
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.name = name
            self.description = description
            self.price = price
            self.isActive = isActive
            self.orderable = orderable
            self.allowedFulfillmentTypes = allowedFulfillmentTypes
            self.locationIds = locationIds
            self.trackQuantity = trackQuantity
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Create.PricingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "quote": .quote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .quote: "quote"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Create.AllowedFulfillmentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pickup": .pickup
            case "delivery": .delivery
            case "digital": .digital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickup: "pickup"
        case .delivery: "delivery"
        case .digital: "digital"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Create {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Create {
    public enum AllowedFulfillmentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case delivery
        case digital
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Replace.PricingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "quote": .quote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .quote: "quote"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Replace.AllowedFulfillmentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pickup": .pickup
            case "delivery": .delivery
            case "digital": .digital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickup: "pickup"
        case .delivery: "delivery"
        case .digital: "digital"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Replace {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.Replace {
    public enum AllowedFulfillmentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case delivery
        case digital
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
