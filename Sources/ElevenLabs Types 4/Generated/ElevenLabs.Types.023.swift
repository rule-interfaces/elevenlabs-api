public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesSearchResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.MessagesSearchResult]
        public var hasMore: Bool
        public var meta: ElevenLabs.ListResponseMeta?
        public var nextCursor: String?

        public init(results: [ElevenLabs.MessagesSearchResult], hasMore: Bool, meta: ElevenLabs.ListResponseMeta? = nil, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.meta = meta
            self.nextCursor = nextCursor
        }
    }
}
