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
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            func create(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.CreateQuery,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.Create
            ) async throws(ElevenLabs.Failure) -> JSON
            func delete(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.DeleteQuery) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "drafts"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "drafts"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.DeleteQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var branchId: String

        public init(branchId: String) {
            self.branchId = branchId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationConfig: JSON
        public var platformSettings: JSON
        public var workflow: ElevenLabs.AgentWorkflowRequestModel
        public var name: String
        public var tags: [String]?

        public init(conversationConfig: JSON, platformSettings: JSON, workflow: ElevenLabs.AgentWorkflowRequestModel, name: String, tags: [String]? = nil) {
            self.conversationConfig = conversationConfig
            self.platformSettings = platformSettings
            self.workflow = workflow
            self.name = name
            self.tags = tags
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var branchId: String

        public init(branchId: String) {
            self.branchId = branchId
        }
    }
}
