public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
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

extension ElevenLabsContracts1.V1.Convai.Agents.Branches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Procedures: Procedures.Interface, Sendable {
        public protocol Interface {
            var compile: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile { get }
            var draft: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft { get }
            var visibility: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility { get }
            func list(
                agentId: String,
                branchId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ListProceduresResponseModel
            func create(agentId: String, branchId: String, _ request: ElevenLabs.CreateProcedureRequestModel) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateProcedureResponseModel
            func get(
                agentId: String,
                branchId: String,
                procedureId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureAtVersionResponseModel
            func delete(agentId: String, branchId: String, procedureId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        HTTP.Body.json(ElevenLabs.CreateProcedureRequestModel.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentVersionId: String?

        public init(agentVersionId: String? = nil) {
            self.agentVersionId = agentVersionId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var versionId: String?
        public var agentVersionId: String?

        public init(versionId: String? = nil, agentVersionId: String? = nil) {
            self.versionId = versionId
            self.agentVersionId = agentVersionId
        }
    }
}
