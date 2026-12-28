public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Twilio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegisterCall: RegisterCall.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create) async throws(ElevenLabs.Failure) -> String
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/twilio/register-call"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var fromNumber: String
        public var toNumber: String
        public var direction: ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.Direction?
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?

        public init(
            agentId: String,
            fromNumber: String,
            toNumber: String,
            direction: ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.Direction? = nil,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
        ) {
            self.agentId = agentId
            self.fromNumber = fromNumber
            self.toNumber = toNumber
            self.direction = direction
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}
