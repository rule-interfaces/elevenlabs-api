public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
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

extension ElevenLabsContracts3.V1.Dubbing.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Language: Language.Interface, Sendable {
        public protocol Interface {
            var transcript: ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript { get }
            func list(projectId: String, _ query: ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageListResponse
            func create(projectId: String, _ request: ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageResponse
            func get(projectId: String, languageId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageResponse
            func delete(projectId: String, languageId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        \.projectId
        "language"
        HTTP.Query.form(ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/project"
        \.projectId
        "language"
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        \.projectId
        "language"
        \.languageId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dubbing/project"
        \.projectId
        "language"
        \.languageId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var status: String?

        public init(cursor: String? = nil, pageSize: Int64? = nil, status: String? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.status = status
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Language.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targetLanguage: String
        public var voiceSettings: ElevenLabs.VoiceSettings?
        public var translations: [String: String]?

        public init(targetLanguage: String, voiceSettings: ElevenLabs.VoiceSettings? = nil, translations: [String: String]? = nil) {
            self.targetLanguage = targetLanguage
            self.voiceSettings = voiceSettings
            self.translations = translations
        }
    }
}
