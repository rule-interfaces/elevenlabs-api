public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Twilio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundCall: OutboundCall.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.TwilioOutboundCallResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/twilio/outbound-call"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var agentPhoneNumberId: String
        public var toNumber: String
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?
        public var callRecordingEnabled: Bool?
        public var telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput?

        public init(
            agentId: String,
            agentPhoneNumberId: String,
            toNumber: String,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil,
            callRecordingEnabled: Bool? = nil,
            telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil
        ) {
            self.agentId = agentId
            self.agentPhoneNumberId = agentPhoneNumberId
            self.toNumber = toNumber
            self.conversationInitiationClientData = conversationInitiationClientData
            self.callRecordingEnabled = callRecordingEnabled
            self.telephonyCallConfig = telephonyCallConfig
        }
    }
}
