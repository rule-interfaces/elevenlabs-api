public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationUserResponseModel: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var lastContactUnixSecs: Int64
        public var firstContactUnixSecs: Int64
        public var conversationCount: Int64
        public var lastContactConversationId: String
        public var sentiment: ElevenLabs.SentimentAggregate
        public var lastContactAgentId: String?
        public var lastContactAgentName: String?
        public var mostFrustratedConversations: [ElevenLabs.FrustratedConversationRef]?

        public init(
            userId: String,
            lastContactUnixSecs: Int64,
            firstContactUnixSecs: Int64,
            conversationCount: Int64,
            lastContactConversationId: String,
            sentiment: ElevenLabs.SentimentAggregate,
            lastContactAgentId: String? = nil,
            lastContactAgentName: String? = nil,
            mostFrustratedConversations: [ElevenLabs.FrustratedConversationRef]? = nil
        ) {
            self.userId = userId
            self.lastContactUnixSecs = lastContactUnixSecs
            self.firstContactUnixSecs = firstContactUnixSecs
            self.conversationCount = conversationCount
            self.lastContactConversationId = lastContactConversationId
            self.sentiment = sentiment
            self.lastContactAgentId = lastContactAgentId
            self.lastContactAgentName = lastContactAgentName
            self.mostFrustratedConversations = mostFrustratedConversations
        }
    }
}
