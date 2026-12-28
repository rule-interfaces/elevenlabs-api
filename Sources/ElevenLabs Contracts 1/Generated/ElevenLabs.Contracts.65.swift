public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func create(conversationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "analysis/run"
    }
}
