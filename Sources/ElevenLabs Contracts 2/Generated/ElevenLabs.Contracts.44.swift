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

extension ElevenLabsContracts2.V1.Convai.SipTrunk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundCall: OutboundCall.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.SIPTrunkOutboundCallResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/sip-trunk/outbound-call"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var agentPhoneNumberId: String
        public var toNumber: String
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?
        public var telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput?
        public var async: Bool?

        public init(
            agentId: String,
            agentPhoneNumberId: String,
            toNumber: String,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil,
            telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil,
            async: Bool? = nil
        ) {
            self.agentId = agentId
            self.agentPhoneNumberId = agentPhoneNumberId
            self.toNumber = toNumber
            self.conversationInitiationClientData = conversationInitiationClientData
            self.telephonyCallConfig = telephonyCallConfig
            self.async = async
        }
    }
}
