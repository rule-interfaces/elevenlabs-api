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
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/analytics/requests"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var startTime: Int64?
        public var endTime: Int64?
        public var limit: Int64?
        public var sort: ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.Sort?
        public var filters: [ElevenLabs.ColumnFilter]?
        public var search: String?

        public init(
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            limit: Int64? = nil,
            sort: ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.Sort? = nil,
            filters: [ElevenLabs.ColumnFilter]? = nil,
            search: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.limit = limit
            self.sort = sort
            self.filters = filters
            self.search = search
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
