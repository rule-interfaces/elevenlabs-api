public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketListItemResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subject: String
        public var status: ElevenLabs.TicketListItemResponse.Status
        public var subscribers: [ElevenLabs.TicketSubscriberResponse]
        public var tagIds: [String]
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var priority: ElevenLabs.TicketListItemResponse.Priority?
        public var requester: ElevenLabs.TicketRequesterResponse?
        public var assignee: ElevenLabs.TicketListItemResponse.Assignee?
        public var secondaryAssignee: ElevenLabs.TicketListItemResponse.SecondaryAssignee?
        public var sla: ElevenLabs.TicketSLASummaryResponse?
        public var deadlineAtUnixSecs: Int64?

        public init(
            id: String,
            subject: String,
            status: ElevenLabs.TicketListItemResponse.Status,
            subscribers: [ElevenLabs.TicketSubscriberResponse],
            tagIds: [String],
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            priority: ElevenLabs.TicketListItemResponse.Priority? = nil,
            requester: ElevenLabs.TicketRequesterResponse? = nil,
            assignee: ElevenLabs.TicketListItemResponse.Assignee? = nil,
            secondaryAssignee: ElevenLabs.TicketListItemResponse.SecondaryAssignee? = nil,
            sla: ElevenLabs.TicketSLASummaryResponse? = nil,
            deadlineAtUnixSecs: Int64? = nil
        ) {
            self.id = id
            self.subject = subject
            self.status = status
            self.subscribers = subscribers
            self.tagIds = tagIds
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.priority = priority
            self.requester = requester
            self.assignee = assignee
            self.secondaryAssignee = secondaryAssignee
            self.sla = sla
            self.deadlineAtUnixSecs = deadlineAtUnixSecs
        }
    }
}

extension ElevenLabs.TicketListItemResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "pending": .pending
            case "waiting": .waiting
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .pending: "pending"
        case .waiting: "waiting"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketListItemResponse.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketListItemResponse.Assignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeResponse(try ElevenLabs.TicketAIAgentAssigneeResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeResponse(try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeResponse(let value): try ElevenLabs.TicketAIAgentAssigneeResponse.coder.json(value)
                case .ticketHumanAgentAssigneeResponse(let value): try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TicketListItemResponse.SecondaryAssignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeResponse(try ElevenLabs.TicketAIAgentAssigneeResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeResponse(try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeResponse(let value): try ElevenLabs.TicketAIAgentAssigneeResponse.coder.json(value)
                case .ticketHumanAgentAssigneeResponse(let value): try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TicketListItemResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}

extension ElevenLabs.TicketListItemResponse {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabs.TicketListItemResponse {
    public enum Assignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}

extension ElevenLabs.TicketListItemResponse {
    public enum SecondaryAssignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}
