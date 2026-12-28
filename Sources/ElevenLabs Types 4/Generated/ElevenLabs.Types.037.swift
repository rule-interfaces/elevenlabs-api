public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationGroupsResponseModel: Hashable, Sendable, JSON.Coded {
        public var conversationGroups: [ElevenLabs.ConversationGroupResponseModel]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(conversationGroups: [ElevenLabs.ConversationGroupResponseModel], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.conversationGroups = conversationGroups
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSpeechEnginesResponse: Hashable, Sendable, JSON.Coded {
        public var speechEngines: [ElevenLabs.SpeechEngineSummaryResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(speechEngines: [ElevenLabs.SpeechEngineSummaryResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.speechEngines = speechEngines
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
