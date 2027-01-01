public import Async_Sequence
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func create(
                conversationId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create
            ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<ElevenLabs.StreamEnvelope, ElevenLabs.Failure>
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Create: HTTP.Streaming {
    public typealias Part = ElevenLabs.StreamEnvelope

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "messages/stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.Input]

        public init(input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.Input]) {
            self.input = input
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.Input {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("client_tool_result") { return .clientToolResultItem(try ElevenLabs.ClientToolResultItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("contextual_update") { return .contextualUpdateInputItem(try ElevenLabs.ContextualUpdateInputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user_message") { return .userMessageInputItem(try ElevenLabs.UserMessageInputItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userMessageInputItem(let value): try ElevenLabs.UserMessageInputItem.coder.json(value)
                case .clientToolResultItem(let value): try ElevenLabs.ClientToolResultItem.coder.json(value)
                case .contextualUpdateInputItem(let value): try ElevenLabs.ContextualUpdateInputItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case userMessageInputItem(ElevenLabs.UserMessageInputItem)
        indirect case clientToolResultItem(ElevenLabs.ClientToolResultItem)
        indirect case contextualUpdateInputItem(ElevenLabs.ContextualUpdateInputItem)
        case other(JSON)
    }
}
