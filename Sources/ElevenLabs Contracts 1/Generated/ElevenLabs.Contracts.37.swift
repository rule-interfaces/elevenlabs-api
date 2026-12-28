public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Facts: Facts.Interface, Sendable {
        public protocol Interface {
            func delete(agentId: String, factId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "user-memory/facts"
        \.factId
    }
}
