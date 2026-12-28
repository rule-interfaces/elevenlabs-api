public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateListResponse: Hashable, Sendable, JSON.Coded {
        public var templates: [ElevenLabs.TemplateSummary]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(templates: [ElevenLabs.TemplateSummary], hasMore: Bool, nextCursor: String? = nil) {
            self.templates = templates
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
