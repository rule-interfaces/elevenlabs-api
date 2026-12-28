import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var textSearch: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch { get }
            var smartSearch: ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch { get }
            var stream: ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream { get }
            func callAsFunction(
                conversationId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders, ElevenLabs.ConversationTurn>
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "messages"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<ElevenLabs.ConversationTurn.Codec>
            >,
            ElevenLabs.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders.self), HTTP.Reply.JSON(ElevenLabs.ConversationTurn.coder)),
            or: ElevenLabs.Failure.refusal
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages {
    public enum RequestValues {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input]
        public var background: Bool?

        public init(input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input], background: Bool? = nil) {
            self.input = input
            self.background = background
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages {
    public enum Reply {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input {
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

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case userMessageInputItem(ElevenLabs.UserMessageInputItem)
        indirect case clientToolResultItem(ElevenLabs.ClientToolResultItem)
        indirect case contextualUpdateInputItem(ElevenLabs.ContextualUpdateInputItem)
        case other(JSON)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
