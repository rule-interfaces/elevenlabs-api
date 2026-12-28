public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compile: Compile.Interface, Sendable {
        public protocol Interface {
            func create(agentId: String, branchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CompileProceduresResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Compile.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "procedures/compile"
    }
}
