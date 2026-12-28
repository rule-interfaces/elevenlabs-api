public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditChapterResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapter: ElevenLabs.ChapterWithContentResponseModel

        public init(chapter: ElevenLabs.ChapterWithContentResponseModel) {
            self.chapter = chapter
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectsResponseModel: Hashable, Sendable, JSON.Coded {
        public var projects: [ElevenLabs.ProjectResponseModel]

        public init(projects: [ElevenLabs.ProjectResponseModel]) {
            self.projects = projects
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddProjectResponseModel: Hashable, Sendable, JSON.Coded {
        public var project: ElevenLabs.ProjectResponseModel

        @inline(never)
        public init(project: ElevenLabs.ProjectResponseModel) {
            self.project = project
        }
    }
}
