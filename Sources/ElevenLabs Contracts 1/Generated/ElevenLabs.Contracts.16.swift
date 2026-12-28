public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func get(agentId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentLinkResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Link: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Link.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "link"
    }
}
