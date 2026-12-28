public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaGenerationListResponse: Hashable, Sendable, JSON.Coded {
        public var generations: [ElevenLabs.MediaGenerationResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(generations: [ElevenLabs.MediaGenerationResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.generations = generations
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
