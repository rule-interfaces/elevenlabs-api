public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func list(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ListResponseAgentDeploymentHistoryItem
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentDeploymentResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "deployments"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "deployments"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deploymentRequest: ElevenLabs.AgentDeploymentRequest

        public init(deploymentRequest: ElevenLabs.AgentDeploymentRequest) {
            self.deploymentRequest = deploymentRequest
        }
    }
}
