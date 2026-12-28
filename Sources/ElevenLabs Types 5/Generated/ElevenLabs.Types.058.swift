public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResultTicketSLAPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.TicketSLAPolicyResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(results: [ElevenLabs.TicketSLAPolicyResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResultTicketListItemResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.TicketListItemResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(results: [ElevenLabs.TicketListItemResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
