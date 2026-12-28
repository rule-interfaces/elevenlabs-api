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

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubagentDependents: SubagentDependents.Interface, Sendable {
        public protocol Interface {
            func get(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentSubagentDependentsResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "subagent-dependents"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
