public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.BatchCalling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspace: Workspace.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceBatchCallsResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/batch-calling/workspace"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var lastDoc: String?
        public var agentId: String?

        public init(limit: Int64? = nil, lastDoc: String? = nil, agentId: String? = nil) {
            self.limit = limit
            self.lastDoc = lastDoc
            self.agentId = agentId
        }
    }
}
