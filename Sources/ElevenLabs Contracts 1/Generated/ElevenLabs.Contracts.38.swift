public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func delete(agentId: String, entityId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "user-memory/entities"
        \.entityId
    }
}
