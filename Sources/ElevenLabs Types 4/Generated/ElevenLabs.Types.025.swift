public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationsPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var conversations: [ElevenLabs.ConversationSummaryResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(conversations: [ElevenLabs.ConversationSummaryResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.conversations = conversations
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationUsersPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var users: [ElevenLabs.ConversationUserResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(users: [ElevenLabs.ConversationUserResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.users = users
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
