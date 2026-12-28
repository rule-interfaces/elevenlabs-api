public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationDetail: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var workspaceId: String
        public var agentId: String
        public var channel: ElevenLabs.ReceptionConversationDetail.Channel
        public var status: ElevenLabs.ReceptionConversationDetail.Status
        public var startTimeUnixSecs: Int64
        public var callDurationSecs: Int64
        public var usage: ElevenLabs.ReceptionConversationUsage
        public var analysis: ElevenLabs.ReceptionConversationAnalysis
        public var recordingAvailable: Bool
        public var transcript: [ElevenLabs.ReceptionTranscriptTurn]
        public var messages: [ElevenLabs.ReceptionConversationCallerMessage]
        public var knowledgeGaps: [ElevenLabs.ReceptionConversationKnowledgeGap]
        public var direction: ElevenLabs.ReceptionConversationDetail.Direction?
        public var callSid: String?

        public init(
            conversationId: String,
            workspaceId: String,
            agentId: String,
            channel: ElevenLabs.ReceptionConversationDetail.Channel,
            status: ElevenLabs.ReceptionConversationDetail.Status,
            startTimeUnixSecs: Int64,
            callDurationSecs: Int64,
            usage: ElevenLabs.ReceptionConversationUsage,
            analysis: ElevenLabs.ReceptionConversationAnalysis,
            recordingAvailable: Bool,
            transcript: [ElevenLabs.ReceptionTranscriptTurn],
            messages: [ElevenLabs.ReceptionConversationCallerMessage],
            knowledgeGaps: [ElevenLabs.ReceptionConversationKnowledgeGap],
            direction: ElevenLabs.ReceptionConversationDetail.Direction? = nil,
            callSid: String? = nil
        ) {
            self.conversationId = conversationId
            self.workspaceId = workspaceId
            self.agentId = agentId
            self.channel = channel
            self.status = status
            self.startTimeUnixSecs = startTimeUnixSecs
            self.callDurationSecs = callDurationSecs
            self.usage = usage
            self.analysis = analysis
            self.recordingAvailable = recordingAvailable
            self.transcript = transcript
            self.messages = messages
            self.knowledgeGaps = knowledgeGaps
            self.direction = direction
            self.callSid = callSid
        }
    }
}

extension ElevenLabs.ReceptionConversationDetail.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "web_voice": .webVoice
            case "human_first": .humanFirst
            case "chat_message": .chatMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .webVoice: "web_voice"
        case .humanFirst: "human_first"
        case .chatMessage: "chat_message"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationDetail.Direction {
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

extension ElevenLabs.ReceptionConversationDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initiated": .initiated
            case "in-progress": .inProgress
            case "processing": .processing
            case "done": .done
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "initiated"
        case .inProgress: "in-progress"
        case .processing: "processing"
        case .done: "done"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationDetail {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case webVoice
        case humanFirst
        case chatMessage
        case other(String)
    }
}

extension ElevenLabs.ReceptionConversationDetail {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}

extension ElevenLabs.ReceptionConversationDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case processing
        case done
        case failed
        case other(String)
    }
}
