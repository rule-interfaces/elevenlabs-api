public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var conversationGroup: ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.Conversations: HTTP.Interface {}
