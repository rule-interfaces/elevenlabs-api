public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationsPage: Hashable, Sendable, JSON.Coded {
        public var conversations: [ElevenLabs.ReceptionConversation]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(conversations: [ElevenLabs.ReceptionConversation], hasMore: Bool, nextCursor: String? = nil) {
            self.conversations = conversations
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
