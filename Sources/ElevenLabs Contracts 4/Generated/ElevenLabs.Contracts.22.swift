public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageLimit: UsageLimit.Interface, Sendable {
        public protocol Interface {
            func replace(
                groupId: String,
                _ request: ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateWorkspaceGroupUsageLimitResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/workspace/groups"
        \.groupId
        "usage-limit"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usageLimit: ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.UsageLimit

        public init(usageLimit: ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.UsageLimit) {
            self.usageLimit = usageLimit
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.UsageLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace {
    public enum UsageLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}
