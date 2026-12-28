public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWhatsAppAccountResponse: Hashable, Sendable, JSON.Coded {
        public var businessAccountId: String
        public var phoneNumberId: String
        public var businessAccountName: String
        public var phoneNumberName: String
        public var phoneNumber: String
        public var accountType: ElevenLabs.GetWhatsAppAccountResponse.AccountType?
        public var assignedAgentId: String?
        public var enableMessaging: Bool?
        public var enableAudioMessageResponse: Bool?
        public var enableTypingIndicator: Bool?
        public var assignedAgentName: String?
        public var isTokenExpired: Bool?

        public init(
            businessAccountId: String,
            phoneNumberId: String,
            businessAccountName: String,
            phoneNumberName: String,
            phoneNumber: String,
            accountType: ElevenLabs.GetWhatsAppAccountResponse.AccountType? = nil,
            assignedAgentId: String? = nil,
            enableMessaging: Bool? = nil,
            enableAudioMessageResponse: Bool? = nil,
            enableTypingIndicator: Bool? = nil,
            assignedAgentName: String? = nil,
            isTokenExpired: Bool? = nil
        ) {
            self.businessAccountId = businessAccountId
            self.phoneNumberId = phoneNumberId
            self.businessAccountName = businessAccountName
            self.phoneNumberName = phoneNumberName
            self.phoneNumber = phoneNumber
            self.accountType = accountType
            self.assignedAgentId = assignedAgentId
            self.enableMessaging = enableMessaging
            self.enableAudioMessageResponse = enableAudioMessageResponse
            self.enableTypingIndicator = enableTypingIndicator
            self.assignedAgentName = assignedAgentName
            self.isTokenExpired = isTokenExpired
        }
    }
}

extension ElevenLabs.GetWhatsAppAccountResponse.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud_api": .cloudApi
            case "coexistence": .coexistence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudApi: "cloud_api"
        case .coexistence: "coexistence"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetWhatsAppAccountResponse {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudApi
        case coexistence
        case other(String)
    }
}
