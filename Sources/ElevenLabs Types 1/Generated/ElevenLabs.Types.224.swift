import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryExotelPhoneCallModel: Hashable, Sendable, JSON.Coded {
        public var direction: ElevenLabs.ConversationHistoryExotelPhoneCallModel.Direction
        public var phoneNumberId: String
        public var agentNumber: String
        public var externalNumber: String
        @Absent(ElevenLabs.ConversationHistoryExotelPhoneCallModel.TypeValue.exotel)
        public let type: ElevenLabs.ConversationHistoryExotelPhoneCallModel.TypeValue
        public var streamSid: String
        public var callSid: String
        public var callResult: ElevenLabs.ConversationHistoryExotelPhoneCallModel.CallResult?

        public init(
            direction: ElevenLabs.ConversationHistoryExotelPhoneCallModel.Direction,
            phoneNumberId: String,
            agentNumber: String,
            externalNumber: String,
            streamSid: String,
            callSid: String,
            callResult: ElevenLabs.ConversationHistoryExotelPhoneCallModel.CallResult? = nil
        ) {
            self.direction = direction
            self.phoneNumberId = phoneNumberId
            self.agentNumber = agentNumber
            self.externalNumber = externalNumber
            self.streamSid = streamSid
            self.callSid = callSid
            self.callResult = callResult
            self.type = .exotel
        }

        private init(
            direction: ElevenLabs.ConversationHistoryExotelPhoneCallModel.Direction,
            phoneNumberId: String,
            agentNumber: String,
            externalNumber: String,
            type: ElevenLabs.ConversationHistoryExotelPhoneCallModel.TypeValue,
            streamSid: String,
            callSid: String,
            callResult: ElevenLabs.ConversationHistoryExotelPhoneCallModel.CallResult?
        ) {
            self.direction = direction
            self.phoneNumberId = phoneNumberId
            self.agentNumber = agentNumber
            self.externalNumber = externalNumber
            self.type = type
            self.streamSid = streamSid
            self.callSid = callSid
            self.callResult = callResult
        }
    }
}

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel.Direction {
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

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel.CallResult {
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

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel {
    public enum CallResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case answered
        case voicemail
        case busy
        case noAnswer
        case failed
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryExotelPhoneCallModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotel
    }
}
