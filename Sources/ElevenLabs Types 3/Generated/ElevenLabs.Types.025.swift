public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationSummaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var agentId: String
        public var status: ElevenLabs.GetConversationSummaryResponseModel.Status
        public var messageCount: Int64
        public var note: String
        public var callSummaryTitle: String?
        public var transcriptSummary: String?
        public var callSuccessful: ElevenLabs.GetConversationSummaryResponseModel.CallSuccessful?
        public var messages: [ElevenLabs.ConversationSummaryMessageModel]?
        public var messagesOmitted: Bool?

        public init(
            conversationId: String,
            agentId: String,
            status: ElevenLabs.GetConversationSummaryResponseModel.Status,
            messageCount: Int64,
            note: String,
            callSummaryTitle: String? = nil,
            transcriptSummary: String? = nil,
            callSuccessful: ElevenLabs.GetConversationSummaryResponseModel.CallSuccessful? = nil,
            messages: [ElevenLabs.ConversationSummaryMessageModel]? = nil,
            messagesOmitted: Bool? = nil
        ) {
            self.conversationId = conversationId
            self.agentId = agentId
            self.status = status
            self.messageCount = messageCount
            self.note = note
            self.callSummaryTitle = callSummaryTitle
            self.transcriptSummary = transcriptSummary
            self.callSuccessful = callSuccessful
            self.messages = messages
            self.messagesOmitted = messagesOmitted
        }
    }
}

extension ElevenLabs.GetConversationSummaryResponseModel.Status {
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

extension ElevenLabs.GetConversationSummaryResponseModel.CallSuccessful {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetConversationSummaryResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case processing
        case done
        case failed
        case other(String)
    }
}

extension ElevenLabs.GetConversationSummaryResponseModel {
    public enum CallSuccessful: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}
