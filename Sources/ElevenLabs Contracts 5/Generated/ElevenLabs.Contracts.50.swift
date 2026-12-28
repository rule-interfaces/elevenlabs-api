public import Byte
import Coder_Macros
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts5.V1.Reception.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recording: Recording.Interface, Sendable {
        public protocol Interface {
            func get(conversationId: String, _ headers: ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/conversations"
        \.conversationId
        "recording"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
