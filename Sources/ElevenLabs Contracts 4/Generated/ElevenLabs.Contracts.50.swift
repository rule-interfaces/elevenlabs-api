import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Support {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tickets: Tickets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketListItemResponse
            func create(_ request: ElevenLabsContracts4.V1.Support.Tickets.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse
            func messages(ticketId: String, _ request: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateTicketMessageResponse
            func get(ticketId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse
            func update(ticketId: String, _ request: ElevenLabsContracts4.V1.Support.Tickets.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Support.Tickets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/tickets"
        HTTP.Query.form(ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/support/tickets"
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Tickets.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/support/tickets"
        \.ticketId
        "messages"
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/tickets"
        \.ticketId
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/support/tickets"
        \.ticketId
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Tickets.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Absent(ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortBy.updatedAt)
        public let sortBy: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortBy
        public var pageSize: Int64?
        public var cursor: String?
        public var search: String?
        public var status: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status]?
        public var priority: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority]?
        public var slaStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus]?
        public var deadlineStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus]?
        public var requesterUserId: [String]?
        public var assigneeId: [String]?
        public var tagIds: [String]?
        public var unassigned: Bool?
        public var sortDirection: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            search: String? = nil,
            status: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status]? = nil,
            priority: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority]? = nil,
            slaStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus]? = nil,
            deadlineStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus]? = nil,
            requesterUserId: [String]? = nil,
            assigneeId: [String]? = nil,
            tagIds: [String]? = nil,
            unassigned: Bool? = nil,
            sortDirection: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.search = search
            self.status = status
            self.priority = priority
            self.slaStatus = slaStatus
            self.deadlineStatus = deadlineStatus
            self.requesterUserId = requesterUserId
            self.assigneeId = assigneeId
            self.tagIds = tagIds
            self.unassigned = unassigned
            self.sortDirection = sortDirection
            self.sortBy = .updatedAt
        }

        private init(
            sortBy: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortBy,
            pageSize: Int64?,
            cursor: String?,
            search: String?,
            status: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status]?,
            priority: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority]?,
            slaStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus]?,
            deadlineStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus]?,
            requesterUserId: [String]?,
            assigneeId: [String]?,
            tagIds: [String]?,
            unassigned: Bool?,
            sortDirection: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection?
        ) {
            self.sortBy = sortBy
            self.pageSize = pageSize
            self.cursor = cursor
            self.search = search
            self.status = status
            self.priority = priority
            self.slaStatus = slaStatus
            self.deadlineStatus = deadlineStatus
            self.requesterUserId = requesterUserId
            self.assigneeId = assigneeId
            self.tagIds = tagIds
            self.unassigned = unassigned
            self.sortDirection = sortDirection
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var author: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Author
        public var subject: String
        public var requester: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Requester?
        public var description: String?
        public var priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Priority?
        public var deadlineAtUnixSecs: Int64?
        public var tagIds: [String]?
        public var assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Assignee?
        public var secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.SecondaryAssignee?
        public var subscribers: [ElevenLabs.TicketSubscriberRequest]?

        public init(
            author: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Author,
            subject: String,
            requester: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Requester? = nil,
            description: String? = nil,
            priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Priority? = nil,
            deadlineAtUnixSecs: Int64? = nil,
            tagIds: [String]? = nil,
            assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Assignee? = nil,
            secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.SecondaryAssignee? = nil,
            subscribers: [ElevenLabs.TicketSubscriberRequest]? = nil
        ) {
            self.author = author
            self.subject = subject
            self.requester = requester
            self.description = description
            self.priority = priority
            self.deadlineAtUnixSecs = deadlineAtUnixSecs
            self.tagIds = tagIds
            self.assignee = assignee
            self.secondaryAssignee = secondaryAssignee
            self.subscribers = subscribers
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var author: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Author
        public var body: String
        public var visibility: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Visibility
        public var status: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Status?

        public init(
            author: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Author,
            body: String,
            visibility: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Visibility,
            status: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Status? = nil
        ) {
            self.author = author
            self.body = body
            self.visibility = visibility
            self.status = status
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var archived: Bool?
        public var subject: String?
        public var status: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Status?
        public var priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Priority?
        public var deadlineAtUnixSecs: Int64?
        public var tagIds: [String]?
        public var assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Assignee?
        public var secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.SecondaryAssignee?
        public var subscribers: [ElevenLabs.TicketSubscriberRequest]?

        public init(
            archived: Bool? = nil,
            subject: String? = nil,
            status: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Status? = nil,
            priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Priority? = nil,
            deadlineAtUnixSecs: Int64? = nil,
            tagIds: [String]? = nil,
            assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Assignee? = nil,
            secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.SecondaryAssignee? = nil,
            subscribers: [ElevenLabs.TicketSubscriberRequest]? = nil
        ) {
            self.archived = archived
            self.subject = subject
            self.status = status
            self.priority = priority
            self.deadlineAtUnixSecs = deadlineAtUnixSecs
            self.tagIds = tagIds
            self.assignee = assignee
            self.secondaryAssignee = secondaryAssignee
            self.subscribers = subscribers
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum Priority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum SlaStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case overdue
        case onTrack = "on_track"
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum DeadlineStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case overdue
        case onTrack = "on_track"
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt = "updated_at"
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Requester {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("slack") { return .ticketRequesterBySlackRequest(try ElevenLabs.TicketRequesterBySlackRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user_id") { return .ticketRequesterByUserIdRequest(try ElevenLabs.TicketRequesterByUserIdRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("email") { return .ticketRequesterByEmailRequest(try ElevenLabs.TicketRequesterByEmailRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketRequesterByUserIdRequest(let value): try ElevenLabs.TicketRequesterByUserIdRequest.coder.json(value)
                case .ticketRequesterByEmailRequest(let value): try ElevenLabs.TicketRequesterByEmailRequest.coder.json(value)
                case .ticketRequesterBySlackRequest(let value): try ElevenLabs.TicketRequesterBySlackRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Author {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("requester") { return .ticketRequesterAuthorRequest(try ElevenLabs.TicketRequesterAuthorRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAuthorRequest(try ElevenLabs.TicketHumanAgentAuthorRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketRequesterAuthorRequest(let value): try ElevenLabs.TicketRequesterAuthorRequest.coder.json(value)
                case .ticketHumanAgentAuthorRequest(let value): try ElevenLabs.TicketHumanAgentAuthorRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Priority {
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

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Assignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeRequest(try ElevenLabs.TicketAIAgentAssigneeRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeRequest(try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeRequest(let value): try ElevenLabs.TicketAIAgentAssigneeRequest.coder.json(value)
                case .ticketHumanAgentAssigneeRequest(let value): try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create.SecondaryAssignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeRequest(try ElevenLabs.TicketAIAgentAssigneeRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeRequest(try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeRequest(let value): try ElevenLabs.TicketAIAgentAssigneeRequest.coder.json(value)
                case .ticketHumanAgentAssigneeRequest(let value): try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create {
    public enum Requester: Hashable, Sendable, JSON.Coded {
        indirect case ticketRequesterByUserIdRequest(ElevenLabs.TicketRequesterByUserIdRequest)
        indirect case ticketRequesterByEmailRequest(ElevenLabs.TicketRequesterByEmailRequest)
        indirect case ticketRequesterBySlackRequest(ElevenLabs.TicketRequesterBySlackRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case ticketRequesterAuthorRequest(ElevenLabs.TicketRequesterAuthorRequest)
        indirect case ticketHumanAgentAuthorRequest(ElevenLabs.TicketHumanAgentAuthorRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create {
    public enum Assignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeRequest(ElevenLabs.TicketAIAgentAssigneeRequest)
        indirect case ticketHumanAgentAssigneeRequest(ElevenLabs.TicketHumanAgentAssigneeRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Create {
    public enum SecondaryAssignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeRequest(ElevenLabs.TicketAIAgentAssigneeRequest)
        indirect case ticketHumanAgentAssigneeRequest(ElevenLabs.TicketHumanAgentAssigneeRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Author {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("requester") { return .ticketRequesterAuthorRequest(try ElevenLabs.TicketRequesterAuthorRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAuthorRequest(try ElevenLabs.TicketHumanAgentAuthorRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketRequesterAuthorRequest(let value): try ElevenLabs.TicketRequesterAuthorRequest.coder.json(value)
                case .ticketHumanAgentAuthorRequest(let value): try ElevenLabs.TicketHumanAgentAuthorRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Status {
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

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case ticketRequesterAuthorRequest(ElevenLabs.TicketRequesterAuthorRequest)
        indirect case ticketHumanAgentAuthorRequest(ElevenLabs.TicketHumanAgentAuthorRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Messages {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Status {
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

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Priority {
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

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Assignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeRequest(try ElevenLabs.TicketAIAgentAssigneeRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeRequest(try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeRequest(let value): try ElevenLabs.TicketAIAgentAssigneeRequest.coder.json(value)
                case .ticketHumanAgentAssigneeRequest(let value): try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update.SecondaryAssignee {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeRequest(try ElevenLabs.TicketAIAgentAssigneeRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeRequest(try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeRequest(let value): try ElevenLabs.TicketAIAgentAssigneeRequest.coder.json(value)
                case .ticketHumanAgentAssigneeRequest(let value): try ElevenLabs.TicketHumanAgentAssigneeRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update {
    public enum Assignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeRequest(ElevenLabs.TicketAIAgentAssigneeRequest)
        indirect case ticketHumanAgentAssigneeRequest(ElevenLabs.TicketHumanAgentAssigneeRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Support.Tickets.Request.Update {
    public enum SecondaryAssignee: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeRequest(ElevenLabs.TicketAIAgentAssigneeRequest)
        indirect case ticketHumanAgentAssigneeRequest(ElevenLabs.TicketHumanAgentAssigneeRequest)
        case other(JSON)
    }
}
