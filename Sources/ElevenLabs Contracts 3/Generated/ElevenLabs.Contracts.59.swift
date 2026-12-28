public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Dubbing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var language: ElevenLabsContracts3.V1.Dubbing.Project.Language { get }
            var transcript: ElevenLabsContracts3.V1.Dubbing.Project.Transcript { get }
            func list(_ query: ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectListResponse
            func create(_ request: ElevenLabsContracts3.V1.Dubbing.Project.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectResponse
            func get(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectResponse
            func delete(projectId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        HTTP.Query.form(ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/project"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Dubbing.Project.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/project"
        \.projectId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dubbing/project"
        \.projectId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var status: String?
        public var sortDirection: ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.SortDirection?

        public init(cursor: String? = nil, pageSize: Int64? = nil, status: String? = nil, sortDirection: ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.SortDirection? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.status = status
            self.sortDirection = sortDirection
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var transcript: HTTP.Body.Multipart.File?
        public var sourceUrl: String?
        public var reference: String?
        public var sourceLanguage: String?
        public var modelId: String?
        public var keyterms: [String]?
        public var webhookIds: [String]?
        public var targetLanguage: String?
        public var priority: Int64?

        public init(
            file: HTTP.Body.Multipart.File? = nil,
            transcript: HTTP.Body.Multipart.File? = nil,
            sourceUrl: String? = nil,
            reference: String? = nil,
            sourceLanguage: String? = nil,
            modelId: String? = nil,
            keyterms: [String]? = nil,
            webhookIds: [String]? = nil,
            targetLanguage: String? = nil,
            priority: Int64? = nil
        ) {
            self.file = file
            self.transcript = transcript
            self.sourceUrl = sourceUrl
            self.reference = reference
            self.sourceLanguage = sourceLanguage
            self.modelId = modelId
            self.keyterms = keyterms
            self.webhookIds = webhookIds
            self.targetLanguage = targetLanguage
            self.priority = priority
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            file: files["file"]?.first,
            transcript: files["transcript"]?.first,
            sourceUrl: values.sourceUrl,
            reference: values.reference,
            sourceLanguage: values.sourceLanguage,
            modelId: values.modelId,
            keyterms: values.keyterms,
            webhookIds: values.webhookIds,
            targetLanguage: values.targetLanguage,
            priority: values.priority
        )
    }

    public var values: Values {
        .init(
            sourceUrl: sourceUrl,
            reference: reference,
            sourceLanguage: sourceLanguage,
            modelId: modelId,
            keyterms: keyterms,
            webhookIds: webhookIds,
            targetLanguage: targetLanguage,
            priority: priority
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        parts["transcript"] = transcript.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Project.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var sourceUrl: String?
        public var reference: String?
        public var sourceLanguage: String?
        public var modelId: String?
        public var keyterms: [String]?
        public var webhookIds: [String]?
        public var targetLanguage: String?
        public var priority: Int64?

        public init(
            sourceUrl: String? = nil,
            reference: String? = nil,
            sourceLanguage: String? = nil,
            modelId: String? = nil,
            keyterms: [String]? = nil,
            webhookIds: [String]? = nil,
            targetLanguage: String? = nil,
            priority: Int64? = nil
        ) {
            self.sourceUrl = sourceUrl
            self.reference = reference
            self.sourceLanguage = sourceLanguage
            self.modelId = modelId
            self.keyterms = keyterms
            self.webhookIds = webhookIds
            self.targetLanguage = targetLanguage
            self.priority = priority
        }
    }
}
