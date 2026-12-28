public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitCampaignRecipient: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var phoneNumbers: [String]?
        public var whatsappUserId: String?
        public var id: String?
        public var timezoneOverride: String?
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput?

        public init(
            phoneNumber: String? = nil,
            phoneNumbers: [String]? = nil,
            whatsappUserId: String? = nil,
            id: String? = nil,
            timezoneOverride: String? = nil,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.phoneNumbers = phoneNumbers
            self.whatsappUserId = whatsappUserId
            self.id = id
            self.timezoneOverride = timezoneOverride
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}
