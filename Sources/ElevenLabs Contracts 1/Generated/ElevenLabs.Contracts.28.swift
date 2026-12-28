public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Draft: Draft.Interface, Sendable {
        public protocol Interface {
            func get(agentId: String, branchId: String, procedureId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel
            func update(
                agentId: String,
                branchId: String,
                procedureId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel
            func delete(agentId: String, branchId: String, procedureId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
        "draft"
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
        "draft"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
        "draft"
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var content: String
        public var type: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.TypeValue
        public var trigger: String?

        public init(name: String, content: String, type: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.TypeValue, trigger: String? = nil) {
            self.name = name
            self.content = content
            self.type = type
            self.trigger = trigger
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free_form": .freeForm
            case "deterministic": .deterministic
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freeForm: "free_form"
        case .deterministic: "deterministic"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeForm
        case deterministic
        case folder
        case other(String)
    }
}
