import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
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
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery,
                _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders
            ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionService]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Services.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService
            func get(serviceId: String, _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService
            func replace(
                serviceId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Services.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse
            func delete(serviceId: String, _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
            func confirmUpdate(
                serviceId: String,
                _ query: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateQuery,
                _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/services"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.self)
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/services"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Services.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/services"
        \.serviceId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/services"
        \.serviceId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Services.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/services"
        \.serviceId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.ConfirmUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/services"
        \.serviceId
        "confirm-update"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateQuery.self)
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var staffId: String?
        public var assetId: String?
        public var isActive: Bool?
        public var kind: ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.Kind?

        public init(staffId: String? = nil, assetId: String? = nil, isActive: Bool? = nil, kind: ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.Kind? = nil) {
            self.staffId = staffId
            self.assetId = assetId
            self.isActive = isActive
            self.kind = kind
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Create.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var variants: [ElevenLabs.ReceptionServiceVariant]?
        public var kind: ElevenLabsContracts5.V1.Reception.Services.Request.Create.Kind?
        public var bufferMinutes: Int64?
        public var serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Create.ServiceLocation?
        public var addOns: [ElevenLabs.ReceptionAddOn]?
        public var maxParticipants: Int64?
        public var capacity: Int64?
        public var isActive: Bool?
        public var anyStaffMember: Bool?
        public var staffIds: [String]?
        public var assetIds: [String]?
        public var advanceBookingMinutes: Int64?
        public var locationIds: [String]?
        public var displayOnBookingPage: Bool?
        public var travelMinutes: Int64?
        public var travelBefore: Bool?
        public var travelAfter: Bool?
        public var promotions: [ElevenLabs.ReceptionServicePromotion]?

        public init(
            name: String,
            pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Create.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
            kind: ElevenLabsContracts5.V1.Reception.Services.Request.Create.Kind? = nil,
            bufferMinutes: Int64? = nil,
            serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Create.ServiceLocation? = nil,
            addOns: [ElevenLabs.ReceptionAddOn]? = nil,
            maxParticipants: Int64? = nil,
            capacity: Int64? = nil,
            isActive: Bool? = nil,
            anyStaffMember: Bool? = nil,
            staffIds: [String]? = nil,
            assetIds: [String]? = nil,
            advanceBookingMinutes: Int64? = nil,
            locationIds: [String]? = nil,
            displayOnBookingPage: Bool? = nil,
            travelMinutes: Int64? = nil,
            travelBefore: Bool? = nil,
            travelAfter: Bool? = nil,
            promotions: [ElevenLabs.ReceptionServicePromotion]? = nil
        ) {
            self.name = name
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.variants = variants
            self.kind = kind
            self.bufferMinutes = bufferMinutes
            self.serviceLocation = serviceLocation
            self.addOns = addOns
            self.maxParticipants = maxParticipants
            self.capacity = capacity
            self.isActive = isActive
            self.anyStaffMember = anyStaffMember
            self.staffIds = staffIds
            self.assetIds = assetIds
            self.advanceBookingMinutes = advanceBookingMinutes
            self.locationIds = locationIds
            self.displayOnBookingPage = displayOnBookingPage
            self.travelMinutes = travelMinutes
            self.travelBefore = travelBefore
            self.travelAfter = travelAfter
            self.promotions = promotions
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var name: String?
        public var description: String?
        public var variants: [ElevenLabs.ReceptionServiceVariant]?
        public var kind: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.Kind?
        public var bufferMinutes: Int64?
        public var serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.ServiceLocation?
        public var addOns: [ElevenLabs.ReceptionAddOn]?
        public var maxParticipants: Int64?
        public var capacity: Int64?
        public var isActive: Bool?
        public var anyStaffMember: Bool?
        public var staffIds: [String]?
        public var assetIds: [String]?
        public var advanceBookingMinutes: Int64?
        public var locationIds: [String]?
        public var displayOnBookingPage: Bool?
        public var travelMinutes: Int64?
        public var travelBefore: Bool?
        public var travelAfter: Bool?
        public var promotions: [ElevenLabs.ReceptionServicePromotion]?
        public var durationMinutes: Int64?
        public var price: Double?

        public init(
            pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
            kind: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.Kind? = nil,
            bufferMinutes: Int64? = nil,
            serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.ServiceLocation? = nil,
            addOns: [ElevenLabs.ReceptionAddOn]? = nil,
            maxParticipants: Int64? = nil,
            capacity: Int64? = nil,
            isActive: Bool? = nil,
            anyStaffMember: Bool? = nil,
            staffIds: [String]? = nil,
            assetIds: [String]? = nil,
            advanceBookingMinutes: Int64? = nil,
            locationIds: [String]? = nil,
            displayOnBookingPage: Bool? = nil,
            travelMinutes: Int64? = nil,
            travelBefore: Bool? = nil,
            travelAfter: Bool? = nil,
            promotions: [ElevenLabs.ReceptionServicePromotion]? = nil,
            durationMinutes: Int64? = nil,
            price: Double? = nil
        ) {
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.name = name
            self.description = description
            self.variants = variants
            self.kind = kind
            self.bufferMinutes = bufferMinutes
            self.serviceLocation = serviceLocation
            self.addOns = addOns
            self.maxParticipants = maxParticipants
            self.capacity = capacity
            self.isActive = isActive
            self.anyStaffMember = anyStaffMember
            self.staffIds = staffIds
            self.assetIds = assetIds
            self.advanceBookingMinutes = advanceBookingMinutes
            self.locationIds = locationIds
            self.displayOnBookingPage = displayOnBookingPage
            self.travelMinutes = travelMinutes
            self.travelBefore = travelBefore
            self.travelAfter = travelAfter
            self.promotions = promotions
            self.durationMinutes = durationMinutes
            self.price = price
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConfirmUpdateQuery: Hashable, Sendable, Form.Coded {
        public var reprice: Bool?

        public init(reprice: Bool? = nil) {
            self.reprice = reprice
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    public struct ConfirmUpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmUpdate: Hashable, Sendable, JSON.Coded {
        public var pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var name: String?
        public var description: String?
        public var variants: [ElevenLabs.ReceptionServiceVariant]?
        public var kind: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.Kind?
        public var bufferMinutes: Int64?
        public var serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.ServiceLocation?
        public var addOns: [ElevenLabs.ReceptionAddOn]?
        public var maxParticipants: Int64?
        public var capacity: Int64?
        public var isActive: Bool?
        public var anyStaffMember: Bool?
        public var staffIds: [String]?
        public var assetIds: [String]?
        public var advanceBookingMinutes: Int64?
        public var locationIds: [String]?
        public var displayOnBookingPage: Bool?
        public var travelMinutes: Int64?
        public var travelBefore: Bool?
        public var travelAfter: Bool?
        public var promotions: [ElevenLabs.ReceptionServicePromotion]?
        public var durationMinutes: Int64?
        public var price: Double?

        public init(
            pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
            kind: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.Kind? = nil,
            bufferMinutes: Int64? = nil,
            serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.ServiceLocation? = nil,
            addOns: [ElevenLabs.ReceptionAddOn]? = nil,
            maxParticipants: Int64? = nil,
            capacity: Int64? = nil,
            isActive: Bool? = nil,
            anyStaffMember: Bool? = nil,
            staffIds: [String]? = nil,
            assetIds: [String]? = nil,
            advanceBookingMinutes: Int64? = nil,
            locationIds: [String]? = nil,
            displayOnBookingPage: Bool? = nil,
            travelMinutes: Int64? = nil,
            travelBefore: Bool? = nil,
            travelAfter: Bool? = nil,
            promotions: [ElevenLabs.ReceptionServicePromotion]? = nil,
            durationMinutes: Int64? = nil,
            price: Double? = nil
        ) {
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.name = name
            self.description = description
            self.variants = variants
            self.kind = kind
            self.bufferMinutes = bufferMinutes
            self.serviceLocation = serviceLocation
            self.addOns = addOns
            self.maxParticipants = maxParticipants
            self.capacity = capacity
            self.isActive = isActive
            self.anyStaffMember = anyStaffMember
            self.staffIds = staffIds
            self.assetIds = assetIds
            self.advanceBookingMinutes = advanceBookingMinutes
            self.locationIds = locationIds
            self.displayOnBookingPage = displayOnBookingPage
            self.travelMinutes = travelMinutes
            self.travelBefore = travelBefore
            self.travelAfter = travelAfter
            self.promotions = promotions
            self.durationMinutes = durationMinutes
            self.price = price
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case rental
        case group
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create.PricingMode {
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

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "rental": .rental
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .rental: "rental"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create.ServiceLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case rental
        case group
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Create {
    public enum ServiceLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case customer
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace.PricingMode {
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

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "rental": .rental
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .rental: "rental"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace.ServiceLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case rental
        case group
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.Replace {
    public enum ServiceLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case customer
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.PricingMode {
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

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "rental": .rental
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .rental: "rental"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.ServiceLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case rental
        case group
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate {
    public enum ServiceLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case customer
        case other(String)
    }
}
