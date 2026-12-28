public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Studio.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chapters: Chapters.Interface, Sendable {
        public protocol Interface {
            var snapshots: ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots { get }
            func convert(
                projectId: String,
                chapterId: String,
                _ query: ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.ConvertQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvertChapterResponseModel
            func list(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetChaptersResponseModel
            func create(projectId: String, _ request: ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddChapterResponseModel
            func get(projectId: String, chapterId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ChapterWithContentResponseModel
            func update(
                projectId: String,
                chapterId: String,
                _ request: ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.EditChapterResponseModel
            func delete(projectId: String, chapterId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteChapterResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "chapters"
        \.chapterId
        "convert"
        HTTP.Query.form(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.ConvertQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        "chapters"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "chapters"
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        "chapters"
        \.chapterId
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "chapters"
        \.chapterId
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/studio/projects"
        \.projectId
        "chapters"
        \.chapterId
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConvertQuery: Hashable, Sendable, Form.Coded {
        public var regenerateOutdated: Bool?

        public init(regenerateOutdated: Bool? = nil) {
            self.regenerateOutdated = regenerateOutdated
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fromUrl: String?

        public init(name: String, fromUrl: String? = nil) {
            self.name = name
            self.fromUrl = fromUrl
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var content: ElevenLabs.ChapterContentInputModel?

        public init(name: String? = nil, content: ElevenLabs.ChapterContentInputModel? = nil) {
            self.name = name
            self.content = content
        }
    }
}
