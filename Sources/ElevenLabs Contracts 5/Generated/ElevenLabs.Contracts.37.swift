public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var usage: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage { get }
            var billingPeriods: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods { get }
            var team: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team { get }
            var subscription: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription { get }
            func list(_ query: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspacesResponse
            func create(_ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ProvisionResellerWorkspaceResponse
            func update(workspaceId: String, _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceSummary
            func delete(workspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceSoftDeleteResponse
            func completeOnboarding(workspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceOnboardingResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/reseller/workspaces"
        \.workspaceId
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/reseller/workspaces"
        \.workspaceId
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.CompleteOnboarding: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "complete-onboarding"
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var search: String?
        public var sort: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.Sort?

        public init(cursor: String? = nil, pageSize: Int64? = nil, search: String? = nil, sort: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.Sort? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.search = search
            self.sort = sort
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var businessName: String
        public var vertical: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.Vertical?
        public var businessCountry: String?
        public var language: String?
        public var templateId: String?
        public var chargeCustomer: Bool?
        public var subscription: ElevenLabs.ProvisionResellerWorkspaceSubscription?
        public var phoneNumber: String?
        public var members: [ElevenLabs.TeamInviteRequest]?
        public var completeOnboarding: Bool?
        public var metadata: [String: String]?
        public var idempotencyKey: String?

        public init(
            businessName: String,
            vertical: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.Vertical? = nil,
            businessCountry: String? = nil,
            language: String? = nil,
            templateId: String? = nil,
            chargeCustomer: Bool? = nil,
            subscription: ElevenLabs.ProvisionResellerWorkspaceSubscription? = nil,
            phoneNumber: String? = nil,
            members: [ElevenLabs.TeamInviteRequest]? = nil,
            completeOnboarding: Bool? = nil,
            metadata: [String: String]? = nil,
            idempotencyKey: String? = nil
        ) {
            self.businessName = businessName
            self.vertical = vertical
            self.businessCountry = businessCountry
            self.language = language
            self.templateId = templateId
            self.chargeCustomer = chargeCustomer
            self.subscription = subscription
            self.phoneNumber = phoneNumber
            self.members = members
            self.completeOnboarding = completeOnboarding
            self.metadata = metadata
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?

        public init(metadata: [String: String]? = nil) {
            self.metadata = metadata
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case newest
        case oldest
        case name
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.Vertical {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "salon_barbershop": .salonBarbershop
            case "nail_beauty": .nailBeauty
            case "spa": .spa
            case "medical": .medical
            case "veterinary": .veterinary
            case "fitness": .fitness
            case "home_services": .homeServices
            case "photography": .photography
            case "consulting": .consulting
            case "restaurant": .restaurant
            case "dental": .dental
            case "auto_service": .autoService
            case "tutoring": .tutoring
            case "legal": .legal
            case "real_estate": .realEstate
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salonBarbershop: "salon_barbershop"
        case .nailBeauty: "nail_beauty"
        case .spa: "spa"
        case .medical: "medical"
        case .veterinary: "veterinary"
        case .fitness: "fitness"
        case .homeServices: "home_services"
        case .photography: "photography"
        case .consulting: "consulting"
        case .restaurant: "restaurant"
        case .dental: "dental"
        case .autoService: "auto_service"
        case .tutoring: "tutoring"
        case .legal: "legal"
        case .realEstate: "real_estate"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create {
    public enum Vertical: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salonBarbershop
        case nailBeauty
        case spa
        case medical
        case veterinary
        case fitness
        case homeServices
        case photography
        case consulting
        case restaurant
        case dental
        case autoService
        case tutoring
        case legal
        case realEstate
        case other
        case otherValue(String)
    }
}
