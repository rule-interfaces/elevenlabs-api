public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspacesUsageResponse
            func get(workspaceId: String, _ query: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceUsage
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces/usage"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "usage"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startUnix: Int64
        public var endUnix: Int64
        public var cursor: String?
        public var pageSize: Int64?

        public init(startUnix: Int64, endUnix: Int64, cursor: String? = nil, pageSize: Int64? = nil) {
            self.startUnix = startUnix
            self.endUnix = endUnix
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startUnix: Int64
        public var endUnix: Int64

        public init(startUnix: Int64, endUnix: Int64) {
            self.startUnix = startUnix
            self.endUnix = endUnix
        }
    }
}
