public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssignableUsers: AssignableUsers.Interface, Sendable {
        public protocol Interface {
            func list(agentId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.AssignableUserResponseModel]
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "triage-tickets/assignable-users"
    }
}
