public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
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

extension ElevenLabsContracts4.V1.Support {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Support.Tags.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketTagResponse
            func create(_ request: ElevenLabsContracts4.V1.Support.Tags.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketTagResponse
            func update(tagId: String, _ request: ElevenLabsContracts4.V1.Support.Tags.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketTagResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tags: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Support.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/tags"
        HTTP.Query.form(ElevenLabsContracts4.V1.Support.Tags.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/support/tags"
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Tags.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/support/tags"
        \.tagId
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Tags.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tags {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Support.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
        public var includeArchived: Bool?
        public var pageSize: Int64?
        public var cursor: String?

        public init(ids: [String]? = nil, includeArchived: Bool? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.ids = ids
            self.includeArchived = includeArchived
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var archived: Bool?

        public init(name: String? = nil, archived: Bool? = nil) {
            self.name = name
            self.archived = archived
        }
    }
}
