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

extension ElevenLabsContracts4.V1.Workspace.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageLimit: UsageLimit.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetMemberUsageLimitResponseModel
            func replace(
                userId: String,
                _ request: ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateMemberUsageLimitResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.UsageLimit: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/members"
        \.userId
        "usage-limit"
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/workspace/members"
        \.userId
        "usage-limit"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request.Replace.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.UsageLimit {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usageLimit: Int64?

        public init(usageLimit: Int64? = nil) {
            self.usageLimit = usageLimit
        }
    }
}
