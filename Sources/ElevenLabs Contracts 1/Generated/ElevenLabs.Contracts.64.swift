public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Turns: Turns.Interface, Sendable {
        public protocol Interface {
            var events: ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events { get }
            func get(conversationId: String, turnId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTurn
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        \.conversationId
        "turns"
        \.turnId
    }
}
