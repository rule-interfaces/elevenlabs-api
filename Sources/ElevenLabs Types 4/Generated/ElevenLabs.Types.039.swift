public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTicketResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subject: String
        public var status: ElevenLabs.GetTicketResponse.Status
        public var tagIds: [String]
        public var subscribers: [ElevenLabs.TicketSubscriberResponse]
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var events: [ElevenLabs.GetTicketResponse.Events]
        public var description: String?
        public var priority: ElevenLabs.GetTicketResponse.Priority?
        public var requester: ElevenLabs.TicketRequesterResponse?
        public var assignee: ElevenLabs.GetTicketResponse.Assignee?
        public var secondaryAssignee: ElevenLabs.GetTicketResponse.SecondaryAssignee?
        public var sla: ElevenLabs.TicketSLASummaryResponse?
        public var deadlineAtUnixSecs: Int64?

        public init(
            id: String,
            subject: String,
            status: ElevenLabs.GetTicketResponse.Status,
            tagIds: [String],
            subscribers: [ElevenLabs.TicketSubscriberResponse],
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            events: [ElevenLabs.GetTicketResponse.Events],
            description: String? = nil,
            priority: ElevenLabs.GetTicketResponse.Priority? = nil,
            requester: ElevenLabs.TicketRequesterResponse? = nil,
            assignee: ElevenLabs.GetTicketResponse.Assignee? = nil,
            secondaryAssignee: ElevenLabs.GetTicketResponse.SecondaryAssignee? = nil,
            sla: ElevenLabs.TicketSLASummaryResponse? = nil,
            deadlineAtUnixSecs: Int64? = nil
        ) {
            self.id = id
            self.subject = subject
            self.status = status
            self.tagIds = tagIds
            self.subscribers = subscribers
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.events = events
            self.description = description
            self.priority = priority
            self.requester = requester
            self.assignee = assignee
            self.secondaryAssignee = secondaryAssignee
            self.sla = sla
            self.deadlineAtUnixSecs = deadlineAtUnixSecs
        }
    }
}

extension ElevenLabs.GetTicketResponse.Status {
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

extension ElevenLabs.GetTicketResponse.Priority {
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

extension ElevenLabs.GetTicketResponse.Assignee {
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

extension ElevenLabs.GetTicketResponse.SecondaryAssignee {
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

extension ElevenLabs.GetTicketResponse.Events {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("subscribers_changed") {
                    return .ticketSubscribersChangedEventResponse(try ElevenLabs.TicketSubscribersChangedEventResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("subject_changed") { return .ticketSubjectChangedEventResponse(try ElevenLabs.TicketSubjectChangedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("status_changed") { return .ticketStatusChangedEventResponse(try ElevenLabs.TicketStatusChangedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tag_ids_changed") { return .ticketTagIdsChangedEventResponse(try ElevenLabs.TicketTagIdsChangedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message") { return .ticketMessageEventResponse(try ElevenLabs.TicketMessageEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ticket_created") { return .ticketCreatedEventResponse(try ElevenLabs.TicketCreatedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ticket_deleted") { return .ticketDeletedEventResponse(try ElevenLabs.TicketDeletedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ticket_archived") { return .ticketArchivedEventResponse(try ElevenLabs.TicketArchivedEventResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("assignee_changed") {
                    return .ticketAssigneeChangedEventResponse(try ElevenLabs.TicketAssigneeChangedEventResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("secondary_assignee_changed") {
                    return .ticketSecondaryAssigneeChangedEventResponse(try ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("priority_changed") {
                    return .ticketPriorityChangedEventResponse(try ElevenLabs.TicketPriorityChangedEventResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("deadline_changed") {
                    return .ticketDeadlineChangedEventResponse(try ElevenLabs.TicketDeadlineChangedEventResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketMessageEventResponse(let value): try ElevenLabs.TicketMessageEventResponse.coder.json(value)
                case .ticketCreatedEventResponse(let value): try ElevenLabs.TicketCreatedEventResponse.coder.json(value)
                case .ticketDeletedEventResponse(let value): try ElevenLabs.TicketDeletedEventResponse.coder.json(value)
                case .ticketArchivedEventResponse(let value): try ElevenLabs.TicketArchivedEventResponse.coder.json(value)
                case .ticketAssigneeChangedEventResponse(let value): try ElevenLabs.TicketAssigneeChangedEventResponse.coder.json(value)
                case .ticketSecondaryAssigneeChangedEventResponse(let value): try ElevenLabs.TicketSecondaryAssigneeChangedEventResponse.coder.json(value)
                case .ticketSubscribersChangedEventResponse(let value): try ElevenLabs.TicketSubscribersChangedEventResponse.coder.json(value)
                case .ticketSubjectChangedEventResponse(let value): try ElevenLabs.TicketSubjectChangedEventResponse.coder.json(value)
                case .ticketPriorityChangedEventResponse(let value): try ElevenLabs.TicketPriorityChangedEventResponse.coder.json(value)
                case .ticketStatusChangedEventResponse(let value): try ElevenLabs.TicketStatusChangedEventResponse.coder.json(value)
                case .ticketDeadlineChangedEventResponse(let value): try ElevenLabs.TicketDeadlineChangedEventResponse.coder.json(value)
                case .ticketTagIdsChangedEventResponse(let value): try ElevenLabs.TicketTagIdsChangedEventResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetTicketResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}

extension ElevenLabs.GetTicketResponse {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabs.GetTicketResponse {
    public enum Assignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}

extension ElevenLabs.GetTicketResponse {
    public enum SecondaryAssignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}

extension ElevenLabs.GetTicketResponse {
    public enum Events: Hashable, Sendable, JSON.Coded {
        indirect case ticketMessageEventResponse(ElevenLabs.TicketMessageEventResponse)
        indirect case ticketCreatedEventResponse(ElevenLabs.TicketCreatedEventResponse)
        indirect case ticketDeletedEventResponse(ElevenLabs.TicketDeletedEventResponse)
        indirect case ticketArchivedEventResponse(ElevenLabs.TicketArchivedEventResponse)
        indirect case ticketAssigneeChangedEventResponse(ElevenLabs.TicketAssigneeChangedEventResponse)
        indirect case ticketSecondaryAssigneeChangedEventResponse(ElevenLabs.TicketSecondaryAssigneeChangedEventResponse)
        indirect case ticketSubscribersChangedEventResponse(ElevenLabs.TicketSubscribersChangedEventResponse)
        indirect case ticketSubjectChangedEventResponse(ElevenLabs.TicketSubjectChangedEventResponse)
        indirect case ticketPriorityChangedEventResponse(ElevenLabs.TicketPriorityChangedEventResponse)
        indirect case ticketStatusChangedEventResponse(ElevenLabs.TicketStatusChangedEventResponse)
        indirect case ticketDeadlineChangedEventResponse(ElevenLabs.TicketDeadlineChangedEventResponse)
        indirect case ticketTagIdsChangedEventResponse(ElevenLabs.TicketTagIdsChangedEventResponse)
        case other(JSON)
    }
}
