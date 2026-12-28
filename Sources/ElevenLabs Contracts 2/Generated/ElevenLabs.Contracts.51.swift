public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WhatsappAccounts: WhatsappAccounts.Interface, Sendable {
        public protocol Interface {
            func get(phoneNumberId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetWhatsAppAccountResponse
            func update(phoneNumberId: String, _ request: ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.Update) async throws(ElevenLabs.Failure) -> JSON
            func delete(phoneNumberId: String) async throws(ElevenLabs.Failure) -> JSON
            func list(_ query: ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListWhatsAppAccountsResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/whatsapp-accounts"
        \.phoneNumberId
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/whatsapp-accounts"
        \.phoneNumberId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/whatsapp-accounts"
        \.phoneNumberId
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/whatsapp-accounts"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var assignedAgentId: String?
        public var enableMessaging: Bool?
        public var enableAudioMessageResponse: Bool?
        public var enableTypingIndicator: Bool?

        public init(assignedAgentId: String? = nil, enableMessaging: Bool? = nil, enableAudioMessageResponse: Bool? = nil, enableTypingIndicator: Bool? = nil) {
            self.assignedAgentId = assignedAgentId
            self.enableMessaging = enableMessaging
            self.enableAudioMessageResponse = enableAudioMessageResponse
            self.enableTypingIndicator = enableTypingIndicator
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?

        public init(agentId: String? = nil) {
            self.agentId = agentId
        }
    }
}
