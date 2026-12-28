public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentInputModel: Hashable, Sendable, JSON.Coded {
        public var blocks: [ElevenLabs.ChapterContentBlockInputModel]

        public init(blocks: [ElevenLabs.ChapterContentBlockInputModel]) {
            self.blocks = blocks
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingLanguageListResponse: Hashable, Sendable, JSON.Coded {
        public var languages: [ElevenLabs.DubbingLanguageResponse]
        public var nextCursor: String?

        public init(languages: [ElevenLabs.DubbingLanguageResponse], nextCursor: String? = nil) {
            self.languages = languages
            self.nextCursor = nextCursor
        }
    }
}
