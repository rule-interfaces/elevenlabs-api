public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            var restore: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Restore { get }
            var cancelDowngrade: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade { get }
            func create(workspaceId: String, _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create) async throws(ElevenLabs.Failure) -> [String: String]
            func update(workspaceId: String, _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update) async throws(ElevenLabs.Failure) -> [String: String]
            func delete(workspaceId: String) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "subscription"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "subscription"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "subscription"
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tierId: String
        public var billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.BillingPeriod?
        public var idempotencyKey: String?

        public init(tierId: String, billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.BillingPeriod? = nil, idempotencyKey: String? = nil) {
            self.tierId = tierId
            self.billingPeriod = billingPeriod
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var tierId: String
        public var billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.BillingPeriod?
        public var idempotencyKey: String?

        public init(tierId: String, billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.BillingPeriod? = nil, idempotencyKey: String? = nil) {
            self.tierId = tierId
            self.billingPeriod = billingPeriod
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.BillingPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly_period": .monthlyPeriod
            case "annual_period": .annualPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthlyPeriod: "monthly_period"
        case .annualPeriod: "annual_period"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case annualPeriod
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.BillingPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly_period": .monthlyPeriod
            case "annual_period": .annualPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthlyPeriod: "monthly_period"
        case .annualPeriod: "annual_period"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case annualPeriod
        case other(String)
    }
}
