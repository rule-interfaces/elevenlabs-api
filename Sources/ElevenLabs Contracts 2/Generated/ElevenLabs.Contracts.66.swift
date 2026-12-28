public import ElevenLabs_Types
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

extension ElevenLabsContracts2.V1.Convai.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversationGroups: ConversationGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupsResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel
            func get(conversationGroupId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel
            func update(
                conversationGroupId: String,
                _ request: ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel
            func delete(conversationGroupId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/realtime/conversation-groups"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/realtime/conversation-groups"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/realtime/conversation-groups"
        \.conversationGroupId
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/realtime/conversation-groups"
        \.conversationGroupId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/realtime/conversation-groups"
        \.conversationGroupId
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var cursor: String?

        public init(pageSize: Int64? = nil, search: String? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.search = search
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request {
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

extension ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request {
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
