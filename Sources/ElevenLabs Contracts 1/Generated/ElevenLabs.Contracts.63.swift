public import Async_Sequence
import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(
                conversationId: String,
                turnId: String,
                _ headers: ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders
            ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<ElevenLabs.StreamEnvelope, ElevenLabs.Failure>
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Get: HTTP.Streaming {
    public typealias Part = ElevenLabs.StreamEnvelope

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        \.conversationId
        "turns"
        \.turnId
        "events"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var lastEventId: String?

        public init(lastEventId: String? = nil) {
            self.lastEventId = lastEventId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders {
    public static var names: [String] { ["Last-Event-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(lastEventId: values.lastEventId)
    }

    public var values: Values { .init(lastEventId: lastEventId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Last-Event-ID")
        public var lastEventId: String?

        public init(lastEventId: String? = nil) {
            self.lastEventId = lastEventId
        }
    }
}
