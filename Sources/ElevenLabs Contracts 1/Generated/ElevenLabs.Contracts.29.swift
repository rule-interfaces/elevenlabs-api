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
    public struct Visibility: Visibility.Interface, Sendable {
        public protocol Interface {
            func update(
                agentId: String,
                branchId: String,
                procedureId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures"
        \.procedureId
        "visibility"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var visibility: ElevenLabs.ProcedureVisibilityInput?

        public init(visibility: ElevenLabs.ProcedureVisibilityInput? = nil) {
            self.visibility = visibility
        }
    }
}
