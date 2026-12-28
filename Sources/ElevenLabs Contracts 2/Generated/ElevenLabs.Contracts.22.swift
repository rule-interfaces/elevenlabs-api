public import ElevenLabs_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(documentationId: String) async throws(ElevenLabs.Failure) -> String
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl/{}")
        "v1/convai/knowledge-base"
        \.documentationId
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: ElevenLabs.Failure.refusal)
    }
}
