public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateRunListResponse: Hashable, Sendable, JSON.Coded {
        public var runs: [ElevenLabs.TemplateRunResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(runs: [ElevenLabs.TemplateRunResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.runs = runs
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
