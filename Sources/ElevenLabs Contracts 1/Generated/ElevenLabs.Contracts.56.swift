public import Byte
public import ElevenLabs_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            func get(conversationId: String) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Audio: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Audio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        \.conversationId
        "audio"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}
