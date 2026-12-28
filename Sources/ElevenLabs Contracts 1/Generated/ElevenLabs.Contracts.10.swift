public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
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
    public struct OutboundMessage: OutboundMessage.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WhatsAppOutboundMessageResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/whatsapp/outbound-message"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var whatsappPhoneNumberId: String
        public var whatsappUserId: String
        public var templateName: String
        public var templateLanguageCode: String
        public var templateParams: [ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.TemplateParams]
        public var agentId: String
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?

        public init(
            whatsappPhoneNumberId: String,
            whatsappUserId: String,
            templateName: String,
            templateLanguageCode: String,
            templateParams: [ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.TemplateParams],
            agentId: String,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
        ) {
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.whatsappUserId = whatsappUserId
            self.templateName = templateName
            self.templateLanguageCode = templateLanguageCode
            self.templateParams = templateParams
            self.agentId = agentId
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.TemplateParams {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("button") { return .whatsAppTemplateButtonComponentParams(try ElevenLabs.WhatsAppTemplateButtonComponentParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("header") { return .whatsAppTemplateHeaderComponentParams(try ElevenLabs.WhatsAppTemplateHeaderComponentParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("body") { return .whatsAppTemplateBodyComponentParams(try ElevenLabs.WhatsAppTemplateBodyComponentParams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .whatsAppTemplateHeaderComponentParams(let value): try ElevenLabs.WhatsAppTemplateHeaderComponentParams.coder.json(value)
                case .whatsAppTemplateBodyComponentParams(let value): try ElevenLabs.WhatsAppTemplateBodyComponentParams.coder.json(value)
                case .whatsAppTemplateButtonComponentParams(let value): try ElevenLabs.WhatsAppTemplateButtonComponentParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create {
    public enum TemplateParams: Hashable, Sendable, JSON.Coded {
        indirect case whatsAppTemplateHeaderComponentParams(ElevenLabs.WhatsAppTemplateHeaderComponentParams)
        indirect case whatsAppTemplateBodyComponentParams(ElevenLabs.WhatsAppTemplateBodyComponentParams)
        indirect case whatsAppTemplateButtonComponentParams(ElevenLabs.WhatsAppTemplateButtonComponentParams)
        case other(JSON)
    }
}
