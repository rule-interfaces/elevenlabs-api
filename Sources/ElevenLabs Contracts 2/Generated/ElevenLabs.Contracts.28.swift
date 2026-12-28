public import ElevenLabs_Types
public import ElevenLabs_Types_2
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
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KnowledgeBase: KnowledgeBase.Interface, Sendable {
        public protocol Interface {
            var summaries: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries { get }
            var url: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url { get }
            var crawl: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl { get }
            var file: ElevenLabsContracts2.V1.Convai.KnowledgeBase.File { get }
            var text: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text { get }
            var folder: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder { get }
            var chunkingOverride: ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride { get }
            var updateFile: ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile { get }
            var ragIndex: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex { get }
            var search: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search { get }
            var dependentAgents: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents { get }
            var content: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Content { get }
            var sourceFileUrl: ElevenLabsContracts2.V1.Convai.KnowledgeBase.SourceFileUrl { get }
            var chunk: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk { get }
            var chunks: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks { get }
            var bulkMove: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove { get }
            var bulkDelete: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseListResponseModel
            func create(
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.CreateQuery,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel
            func get(
                documentationId: String,
                _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Get
            func update(
                documentationId: String,
                _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Update
            func delete(documentationId: String, _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.DeleteQuery) async throws(ElevenLabs.Failure) -> JSON
            func refresh(documentationId: String) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Refresh
            func move(documentId: String, _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Move) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.CreateQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/knowledge-base/crawl", "v1/convai/knowledge-base/rag-index", "v1/convai/knowledge-base/search", "v1/convai/knowledge-base/summaries")
        "v1/convai/knowledge-base"
        \.documentationId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/knowledge-base"
        \.documentationId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/knowledge-base"
        \.documentationId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.DeleteQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base"
        \.documentationId
        "refresh"
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Move: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base"
        \.documentId
        "move"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Move.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var showOnlyOwnedDocuments: Bool?
        public var createdByUserId: String?
        public var types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.Types]?
        public var parentFolderId: String?
        public var ancestorFolderId: String?
        public var foldersFirst: Bool?
        public var sortDirection: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortDirection?
        public var sortBy: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortBy?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            search: String? = nil,
            showOnlyOwnedDocuments: Bool? = nil,
            createdByUserId: String? = nil,
            types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.Types]? = nil,
            parentFolderId: String? = nil,
            ancestorFolderId: String? = nil,
            foldersFirst: Bool? = nil,
            sortDirection: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortDirection? = nil,
            sortBy: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortBy? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.search = search
            self.showOnlyOwnedDocuments = showOnlyOwnedDocuments
            self.createdByUserId = createdByUserId
            self.types = types
            self.parentFolderId = parentFolderId
            self.ancestorFolderId = ancestorFolderId
            self.foldersFirst = foldersFirst
            self.sortDirection = sortDirection
            self.sortBy = sortBy
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?

        public init(agentId: String? = nil) {
            self.agentId = agentId
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var name: String?
        public var url: String?

        public init(file: HTTP.Body.Multipart.File? = nil, name: String? = nil, url: String? = nil) {
            self.file = file
            self.name = name
            self.url = url
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?

        public init(agentId: String? = nil) {
            self.agentId = agentId
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var content: String?
        public var enableAutoSync: Bool?
        public var autoRemove: Bool?
        public var minimumFrequencyDays: Int64?
        public var tightenOnly: Bool?

        public init(name: String? = nil, content: String? = nil, enableAutoSync: Bool? = nil, autoRemove: Bool? = nil, minimumFrequencyDays: Int64? = nil, tightenOnly: Bool? = nil) {
            self.name = name
            self.content = content
            self.enableAutoSync = enableAutoSync
            self.autoRemove = autoRemove
            self.minimumFrequencyDays = minimumFrequencyDays
            self.tightenOnly = tightenOnly
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var moveTo: String?

        public init(moveTo: String? = nil) {
            self.moveTo = moveTo
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case getKnowledgeBaseUrlResponseModel(ElevenLabs.GetKnowledgeBaseURLResponseModel)
        indirect case getKnowledgeBaseFileResponseModel(ElevenLabs.GetKnowledgeBaseFileResponseModel)
        indirect case getKnowledgeBaseTextResponseModel(ElevenLabs.GetKnowledgeBaseTextResponseModel)
        indirect case getKnowledgeBaseFolderResponseModel(ElevenLabs.GetKnowledgeBaseFolderResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case getKnowledgeBaseUrlResponseModel(ElevenLabs.GetKnowledgeBaseURLResponseModel)
        indirect case getKnowledgeBaseFileResponseModel(ElevenLabs.GetKnowledgeBaseFileResponseModel)
        indirect case getKnowledgeBaseTextResponseModel(ElevenLabs.GetKnowledgeBaseTextResponseModel)
        indirect case getKnowledgeBaseFolderResponseModel(ElevenLabs.GetKnowledgeBaseFolderResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply {
    public enum Refresh: Hashable, Sendable, JSON.Coded {
        indirect case getKnowledgeBaseUrlResponseModel(ElevenLabs.GetKnowledgeBaseURLResponseModel)
        indirect case getKnowledgeBaseFileResponseModel(ElevenLabs.GetKnowledgeBaseFileResponseModel)
        indirect case getKnowledgeBaseTextResponseModel(ElevenLabs.GetKnowledgeBaseTextResponseModel)
        indirect case getKnowledgeBaseFolderResponseModel(ElevenLabs.GetKnowledgeBaseFolderResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case url
        case text
        case folder
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case size
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first, name: values.name, url: values.url)
    }

    public var values: Values { .init(name: name, url: url) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var url: String?

        public init(name: String? = nil, url: String? = nil) {
            self.name = name
            self.url = url
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("url") { return .getKnowledgeBaseUrlResponseModel(try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .getKnowledgeBaseFileResponseModel(try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .getKnowledgeBaseFolderResponseModel(try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .getKnowledgeBaseTextResponseModel(try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getKnowledgeBaseUrlResponseModel(let value): try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.json(value)
                case .getKnowledgeBaseFileResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.json(value)
                case .getKnowledgeBaseTextResponseModel(let value): try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.json(value)
                case .getKnowledgeBaseFolderResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Update {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("url") { return .getKnowledgeBaseUrlResponseModel(try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .getKnowledgeBaseFileResponseModel(try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .getKnowledgeBaseFolderResponseModel(try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .getKnowledgeBaseTextResponseModel(try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getKnowledgeBaseUrlResponseModel(let value): try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.json(value)
                case .getKnowledgeBaseFileResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.json(value)
                case .getKnowledgeBaseTextResponseModel(let value): try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.json(value)
                case .getKnowledgeBaseFolderResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Refresh {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("url") { return .getKnowledgeBaseUrlResponseModel(try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .getKnowledgeBaseFileResponseModel(try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .getKnowledgeBaseFolderResponseModel(try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .getKnowledgeBaseTextResponseModel(try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getKnowledgeBaseUrlResponseModel(let value): try ElevenLabs.GetKnowledgeBaseURLResponseModel.coder.json(value)
                case .getKnowledgeBaseFileResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFileResponseModel.coder.json(value)
                case .getKnowledgeBaseTextResponseModel(let value): try ElevenLabs.GetKnowledgeBaseTextResponseModel.coder.json(value)
                case .getKnowledgeBaseFolderResponseModel(let value): try ElevenLabs.GetKnowledgeBaseFolderResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
