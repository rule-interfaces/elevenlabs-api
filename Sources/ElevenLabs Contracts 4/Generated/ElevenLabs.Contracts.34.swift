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

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageByProductOverTime: UsageByProductOverTime.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/analytics/query/usage-by-product-over-time"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var startTime: Int64
        public var endTime: Int64
        public var intervalSeconds: Int64?
        public var groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.GroupBy]?
        public var filters: [ElevenLabs.ColumnFilter]?
        public var timeZone: String?

        public init(
            startTime: Int64,
            endTime: Int64,
            intervalSeconds: Int64? = nil,
            groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.GroupBy]? = nil,
            filters: [ElevenLabs.ColumnFilter]? = nil,
            timeZone: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.intervalSeconds = intervalSeconds
            self.groupBy = groupBy
            self.filters = filters
            self.timeZone = timeZone
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product_type": .productType
            case "model": .model
            case "voice_id": .voiceId
            case "user_id": .userId
            case "fiat_currency": .fiatCurrency
            case "fiat_charge_type": .fiatChargeType
            case "region": .region
            case "reporting_workspace_id": .reportingWorkspaceId
            case "request_source": .requestSource
            case "resource_id": .resourceId
            case "subresource_id": .subresourceId
            case "request_queue_type": .requestQueueType
            case "voice_multiplier": .voiceMultiplier
            case "hashed_xi_api_key": .hashedXiApiKey
            case "billing_group_id": .billingGroupId
            case "surface": .surface
            case "actor": .actor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productType: "product_type"
        case .model: "model"
        case .voiceId: "voice_id"
        case .userId: "user_id"
        case .fiatCurrency: "fiat_currency"
        case .fiatChargeType: "fiat_charge_type"
        case .region: "region"
        case .reportingWorkspaceId: "reporting_workspace_id"
        case .requestSource: "request_source"
        case .resourceId: "resource_id"
        case .subresourceId: "subresource_id"
        case .requestQueueType: "request_queue_type"
        case .voiceMultiplier: "voice_multiplier"
        case .hashedXiApiKey: "hashed_xi_api_key"
        case .billingGroupId: "billing_group_id"
        case .surface: "surface"
        case .actor: "actor"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productType
        case model
        case voiceId
        case userId
        case fiatCurrency
        case fiatChargeType
        case region
        case reportingWorkspaceId
        case requestSource
        case resourceId
        case subresourceId
        case requestQueueType
        case voiceMultiplier
        case hashedXiApiKey
        case billingGroupId
        case surface
        case actor
        case other(String)
    }
}
