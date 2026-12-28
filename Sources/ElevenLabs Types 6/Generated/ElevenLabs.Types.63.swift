public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCallRecipientResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: ElevenLabs.OutboundCallRecipientResponseModel.Status
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var phoneNumber: String?
        public var whatsappUserId: String?
        public var conversationId: String?
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataInternal?

        @inline(never)
        public init(
            id: String,
            status: ElevenLabs.OutboundCallRecipientResponseModel.Status,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            phoneNumber: String? = nil,
            whatsappUserId: String? = nil,
            conversationId: String? = nil,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataInternal? = nil
        ) {
            self.id = id
            self.status = status
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.phoneNumber = phoneNumber
            self.whatsappUserId = whatsappUserId
            self.conversationId = conversationId
            self.conversationInitiationClientData = conversationInitiationClientData
        }
    }
}

extension ElevenLabs.OutboundCallRecipientResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "dispatched": .dispatched
            case "initiated": .initiated
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            case "voicemail": .voicemail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .dispatched: "dispatched"
        case .initiated: "initiated"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .voicemail: "voicemail"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OutboundCallRecipientResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case dispatched
        case initiated
        case inProgress
        case completed
        case failed
        case cancelled
        case voicemail
        case other(String)
    }
}
