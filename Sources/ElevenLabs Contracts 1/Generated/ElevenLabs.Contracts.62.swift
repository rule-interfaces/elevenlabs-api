public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(conversationId: String, _ request: ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request.Create) async throws(ElevenLabs.Failure)
            func delete(conversationId: String, tagId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Tags: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Tags.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "tags"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/conversations"
        \.conversationId
        "tags"
        \.tagId
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Tags {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagIds: [String]

        public init(tagIds: [String]) {
            self.tagIds = tagIds
        }
    }
}
