public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppConversationInfo: Hashable, Sendable, JSON.Coded {
        public var whatsappUserId: String
        public var direction: ElevenLabs.WhatsAppConversationInfo.Direction?
        public var whatsappPhoneNumberId: String?
        public var awaitingFirstUserMessage: Bool?
        public var recipient: ElevenLabs.WhatsAppRecipient?
        public var callPermissionRequest: ElevenLabs.WhatsAppCallPermissionRequest?
        public var callResult: ElevenLabs.WhatsAppConversationInfo.CallResult?
        public var openingMessage: ElevenLabs.WhatsAppOpeningMessage?

        public init(
            whatsappUserId: String,
            direction: ElevenLabs.WhatsAppConversationInfo.Direction? = nil,
            whatsappPhoneNumberId: String? = nil,
            awaitingFirstUserMessage: Bool? = nil,
            recipient: ElevenLabs.WhatsAppRecipient? = nil,
            callPermissionRequest: ElevenLabs.WhatsAppCallPermissionRequest? = nil,
            callResult: ElevenLabs.WhatsAppConversationInfo.CallResult? = nil,
            openingMessage: ElevenLabs.WhatsAppOpeningMessage? = nil
        ) {
            self.whatsappUserId = whatsappUserId
            self.direction = direction
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.awaitingFirstUserMessage = awaitingFirstUserMessage
            self.recipient = recipient
            self.callPermissionRequest = callPermissionRequest
            self.callResult = callResult
            self.openingMessage = openingMessage
        }
    }
}

extension ElevenLabs.WhatsAppConversationInfo.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WhatsAppConversationInfo.CallResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "answered": .answered
            case "voicemail": .voicemail
            case "busy": .busy
            case "no_answer": .noAnswer
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .answered: "answered"
        case .voicemail: "voicemail"
        case .busy: "busy"
        case .noAnswer: "no_answer"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WhatsAppConversationInfo {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case unknown
        case other(String)
    }
}

extension ElevenLabs.WhatsAppConversationInfo {
    public enum CallResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case answered
        case voicemail
        case busy
        case noAnswer
        case failed
        case other(String)
    }
}
