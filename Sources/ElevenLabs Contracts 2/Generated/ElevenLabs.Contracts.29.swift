public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.Tools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DependentAgents: DependentAgents.Interface, Sendable {
        public protocol Interface {
            func get(toolId: String, _ query: ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetToolDependentAgentsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.DependentAgents: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tools"
        \.toolId
        "dependent-agents"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.DependentAgents {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var includeBranches: Bool?

        public init(cursor: String? = nil, pageSize: Int64? = nil, includeBranches: Bool? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.includeBranches = includeBranches
        }
    }
}
