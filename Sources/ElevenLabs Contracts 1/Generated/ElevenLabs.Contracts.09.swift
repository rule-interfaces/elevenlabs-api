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

extension ElevenLabsContracts1.V1.Convai.Whatsapp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundCall: OutboundCall.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WhatsAppOutboundCallResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/whatsapp/outbound-call"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var whatsappPhoneNumberId: String
        public var whatsappUserId: String
        public var whatsappCallPermissionRequestTemplateName: String
        public var whatsappCallPermissionRequestTemplateLanguageCode: String
        public var agentId: String
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?

        public init(
            whatsappPhoneNumberId: String,
            whatsappUserId: String,
            whatsappCallPermissionRequestTemplateName: String,
            whatsappCallPermissionRequestTemplateLanguageCode: String,
            agentId: String,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
        ) {
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.whatsappUserId = whatsappUserId
            self.whatsappCallPermissionRequestTemplateName = whatsappCallPermissionRequestTemplateName
            self.whatsappCallPermissionRequestTemplateLanguageCode = whatsappCallPermissionRequestTemplateLanguageCode
            self.agentId = agentId
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}
