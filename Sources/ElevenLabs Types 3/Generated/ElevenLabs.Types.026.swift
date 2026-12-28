public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSIPLogMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var sipMessages: [ElevenLabs.SIPLogMessage]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(sipMessages: [ElevenLabs.SIPLogMessage], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.sipMessages = sipMessages
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
