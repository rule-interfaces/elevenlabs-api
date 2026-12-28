public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationTagsPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var conversationTags: [ElevenLabs.ConversationTagResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(conversationTags: [ElevenLabs.ConversationTagResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.conversationTags = conversationTags
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
