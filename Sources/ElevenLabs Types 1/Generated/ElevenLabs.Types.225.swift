public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistorySIPTrunkingPhoneCallModel: Hashable, Sendable, JSON.Coded {
        public var direction: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.Direction
        public var phoneNumberId: String
        public var agentNumber: String
        public var externalNumber: String
        public let type: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.TypeValue
        public var callSid: String
        public var callResult: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.CallResult?
        public var callId: String?
        public var conferenceTransferSipCallId: String?
        public var sipHeaderDynamicVariables: [String: String]?

        public init(
            direction: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.Direction,
            phoneNumberId: String,
            agentNumber: String,
            externalNumber: String,
            callSid: String,
            callResult: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.CallResult? = nil,
            callId: String? = nil,
            conferenceTransferSipCallId: String? = nil,
            sipHeaderDynamicVariables: [String: String]? = nil
        ) {
            self.direction = direction
            self.phoneNumberId = phoneNumberId
            self.agentNumber = agentNumber
            self.externalNumber = externalNumber
            self.callSid = callSid
            self.callResult = callResult
            self.callId = callId
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
            self.sipHeaderDynamicVariables = sipHeaderDynamicVariables
            self.type = .sipTrunking
        }

        private init(
            direction: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.Direction,
            phoneNumberId: String,
            agentNumber: String,
            externalNumber: String,
            type: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.TypeValue,
            callSid: String,
            callResult: ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.CallResult?,
            callId: String?,
            conferenceTransferSipCallId: String?,
            sipHeaderDynamicVariables: [String: String]?
        ) {
            self.direction = direction
            self.phoneNumberId = phoneNumberId
            self.agentNumber = agentNumber
            self.externalNumber = externalNumber
            self.type = type
            self.callSid = callSid
            self.callResult = callResult
            self.callId = callId
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
            self.sipHeaderDynamicVariables = sipHeaderDynamicVariables
        }
    }
}

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.CallResult {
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

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel {
    public enum CallResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case answered
        case voicemail
        case busy
        case noAnswer
        case failed
        case other(String)
    }
}

extension ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipTrunking = "sip_trunking"
    }
}
