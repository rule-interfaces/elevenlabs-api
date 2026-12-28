public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastProjectResponseModel: Hashable, Sendable, JSON.Coded {
        public var project: ElevenLabs.ProjectResponseModel

        @inline(never)
        public init(project: ElevenLabs.ProjectResponseModel) {
            self.project = project
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChaptersResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapters: [ElevenLabs.ChapterResponseModel]

        public init(chapters: [ElevenLabs.ChapterResponseModel]) {
            self.chapters = chapters
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChapterResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapter: ElevenLabs.ChapterWithContentResponseModel

        public init(chapter: ElevenLabs.ChapterWithContentResponseModel) {
            self.chapter = chapter
        }
    }
}
