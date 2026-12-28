public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCallRecipient: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var phoneNumber: String?
        public var whatsappUserId: String?
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?

        public init(id: String? = nil, phoneNumber: String? = nil, whatsappUserId: String? = nil, conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil) {
            self.id = id
            self.phoneNumber = phoneNumber
            self.whatsappUserId = whatsappUserId
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}
