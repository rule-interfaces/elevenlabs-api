import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var recording: ElevenLabsContracts5.V1.Reception.Conversations.Recording { get }
            func list(
                _ query: ElevenLabsContracts5.V1.Reception.Conversations.Request.ListQuery,
                _ headers: ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationsPage
            func get(conversationId: String, _ headers: ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationDetail
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/conversations"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Conversations.Request.ListQuery.self)
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/conversations"
        \.conversationId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?
        public var cursor: String?
        public var pageSize: Int64?
        public var callStartAfterUnix: Int64?
        public var callStartBeforeUnix: Int64?

        public init(agentId: String? = nil, cursor: String? = nil, pageSize: Int64? = nil, callStartAfterUnix: Int64? = nil, callStartBeforeUnix: Int64? = nil) {
            self.agentId = agentId
            self.cursor = cursor
            self.pageSize = pageSize
            self.callStartAfterUnix = callStartAfterUnix
            self.callStartBeforeUnix = callStartBeforeUnix
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
