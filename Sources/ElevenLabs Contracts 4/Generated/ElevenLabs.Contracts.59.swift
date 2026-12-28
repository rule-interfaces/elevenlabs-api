public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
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

extension ElevenLabsContracts4.V1.Music {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finetunes: Finetunes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetunePageResponseModel
            func create(_ request: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel
            func get(finetuneId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel
            func update(finetuneId: String, _ request: ElevenLabsContracts4.V1.Music.Finetunes.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel
            func delete(finetuneId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.Finetunes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/music/finetunes"
        HTTP.Query.form(ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/finetunes"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/music/finetunes"
        \.finetuneId
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/music/finetunes"
        \.finetuneId
        HTTP.Body.json(ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/music/finetunes"
        \.finetuneId
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Visibility?
        public var createdBy: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.CreatedBy?
        public var sort: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Sort?
        public var sortDirection: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.SortDirection?

        public init(
            cursor: String? = nil,
            pageSize: Int64? = nil,
            visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Visibility? = nil,
            createdBy: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.CreatedBy? = nil,
            sort: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Sort? = nil,
            sortDirection: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.SortDirection? = nil
        ) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.visibility = visibility
            self.createdBy = createdBy
            self.sort = sort
            self.sortDirection = sortDirection
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var primaryGenre: String
        public var filesValue: [HTTP.Body.Multipart.File]
        public var tags: [String]?
        public var visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility?
        public var modelId: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId?

        public init(
            name: String,
            primaryGenre: String,
            filesValue: [HTTP.Body.Multipart.File] = [],
            tags: [String]? = nil,
            visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility? = nil,
            modelId: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId? = nil
        ) {
            self.name = name
            self.primaryGenre = primaryGenre
            self.filesValue = filesValue
            self.tags = tags
            self.visibility = visibility
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var tags: [String]?
        public var primaryGenre: String?
        public var visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.Visibility?

        public init(name: String? = nil, tags: [String]? = nil, primaryGenre: String? = nil, visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.Visibility? = nil) {
            self.name = name
            self.tags = tags
            self.primaryGenre = primaryGenre
            self.visibility = visibility
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Visibility {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.CreatedBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery {
    public enum Visibility: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case workspace
        case `public`
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery {
    public enum CreatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `self`
        case workspace
        case elevenlabs
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case name
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values {
    public enum Visibility: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case workspace
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values {
    public enum ModelId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case musicV1 = "music_v1"
        case musicV2 = "music_v2"
        case musicV25 = "music_v2_5"
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(name: values.name, primaryGenre: values.primaryGenre, filesValue: files["files"] ?? [], tags: values.tags, visibility: values.visibility, modelId: values.modelId)
    }

    public var values: Values { .init(name: name, primaryGenre: primaryGenre, tags: tags, visibility: visibility, modelId: modelId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var primaryGenre: String
        public var tags: [String]?
        public var visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility?
        public var modelId: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId?

        public init(
            name: String,
            primaryGenre: String,
            tags: [String]? = nil,
            visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility? = nil,
            modelId: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId? = nil
        ) {
            self.name = name
            self.primaryGenre = primaryGenre
            self.tags = tags
            self.visibility = visibility
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Finetunes.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case workspace
        case other(String)
    }
}
