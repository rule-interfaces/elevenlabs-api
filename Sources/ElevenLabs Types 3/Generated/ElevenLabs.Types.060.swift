public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResultTicketRequesterResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.TicketRequesterResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(results: [ElevenLabs.TicketRequesterResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResultTicketTagResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.TicketTagResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(results: [ElevenLabs.TicketTagResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
