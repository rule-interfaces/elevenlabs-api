public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/analytics/usage"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var startTime: Int64
        public var endTime: Int64
        public var intervalSeconds: Int64
        public var groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.GroupBy]?
        public var filters: [ElevenLabs.MetronomeUsageColumnFilter]?

        public init(
            startTime: Int64,
            endTime: Int64,
            intervalSeconds: Int64,
            groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.GroupBy]? = nil,
            filters: [ElevenLabs.MetronomeUsageColumnFilter]? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.intervalSeconds = intervalSeconds
            self.groupBy = groupBy
            self.filters = filters
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model": .model
            case "request_source": .requestSource
            case "fiat_charge_type": .fiatChargeType
            case "fiat_currency": .fiatCurrency
            case "user_id": .userId
            case "hashed_xi_api_key": .hashedXiApiKey
            case "region": .region
            case "reporting_workspace_id": .reportingWorkspaceId
            case "billing_group_id": .billingGroupId
            case "product_type": .productType
            case "surface": .surface
            case "actor": .actor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "model"
        case .requestSource: "request_source"
        case .fiatChargeType: "fiat_charge_type"
        case .fiatCurrency: "fiat_currency"
        case .userId: "user_id"
        case .hashedXiApiKey: "hashed_xi_api_key"
        case .region: "region"
        case .reportingWorkspaceId: "reporting_workspace_id"
        case .billingGroupId: "billing_group_id"
        case .productType: "product_type"
        case .surface: "surface"
        case .actor: "actor"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case requestSource
        case fiatChargeType
        case fiatCurrency
        case userId
        case hashedXiApiKey
        case region
        case reportingWorkspaceId
        case billingGroupId
        case productType
        case surface
        case actor
        case other(String)
    }
}
