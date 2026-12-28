public import ElevenLabs_Types
public import ElevenLabs_Types_1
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

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts1.V1.Convai.Tags.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationTagsPageResponseModel
            func create(_ request: ElevenLabsContracts1.V1.Convai.Tags.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel
            func get(tagId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel
            func update(tagId: String, _ request: ElevenLabsContracts1.V1.Convai.Tags.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel
            func delete(tagId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tags"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Tags.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/tags"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Tags.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tags"
        \.tagId
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/tags"
        \.tagId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Tags.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/tags"
        \.tagId
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String?

        public init(title: String, description: String? = nil) {
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
        }
    }
}
