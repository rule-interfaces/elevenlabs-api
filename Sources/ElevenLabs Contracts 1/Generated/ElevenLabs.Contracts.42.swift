public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Size: Size.Interface, Sendable {
        public protocol Interface {
            func get(agentId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentKnowledgebaseSizeResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agent"
        \.agentId
        "knowledge-base/size"
    }
}
