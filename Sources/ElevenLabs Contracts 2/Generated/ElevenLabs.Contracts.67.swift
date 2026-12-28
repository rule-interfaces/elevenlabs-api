public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversationGroup: ConversationGroup.Interface, Sendable {
        public protocol Interface {
            func replace(conversationId: String, _ request: ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request.Replace) async throws(ElevenLabs.Failure) -> JSON
            func delete(conversationId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/convai/realtime/conversations"
        \.conversationId
        "conversation-group"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request.Replace.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/realtime/conversations"
        \.conversationId
        "conversation-group"
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conversationGroupId: String

        public init(conversationGroupId: String) {
            self.conversationGroupId = conversationGroupId
        }
    }
}
