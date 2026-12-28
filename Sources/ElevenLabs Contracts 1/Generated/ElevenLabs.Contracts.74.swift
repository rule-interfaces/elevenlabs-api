public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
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

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TriageTickets: TriageTickets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentIssuesPageResponseModel
            func create(_ request: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
            func get(agentqaTicketId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
            func update(agentqaTicketId: String, _ request: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
            func delete(agentqaTicketId: String) async throws(ElevenLabs.Failure)
            func comments(agentqaTicketId: String, _ request: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Comments) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
            func merge(agentqaTicketId: String, _ request: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Merge) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
            func turnComments(
                agentqaTicketId: String,
                _ request: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.TurnComments
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/triage-tickets"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/triage-tickets"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/triage-tickets"
        \.agentqaTicketId
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/triage-tickets"
        \.agentqaTicketId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/triage-tickets"
        \.agentqaTicketId
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Comments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/triage-tickets"
        \.agentqaTicketId
        "comments"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Comments.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/triage-tickets"
        \.agentqaTicketId
        "merge"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Merge.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.TurnComments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/triage-tickets"
        \.agentqaTicketId
        "turn-comments"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TriageTickets.Request.TurnComments.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var agentId: String?
        public var conversationId: String?
        public var status: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Status?
        public var sources: [ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Sources]?
        public var priorities: [ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Priorities]?
        public var sortBy: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.SortBy?
        public var ownerUserId: String?
        public var assigneeUserId: String?
        public var label: String?
        public var mergedIntoIssueId: String?
        public var mergedIntoTicketId: String?
        public var search: String?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            agentId: String? = nil,
            conversationId: String? = nil,
            status: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Status? = nil,
            sources: [ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Sources]? = nil,
            priorities: [ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Priorities]? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.SortBy? = nil,
            ownerUserId: String? = nil,
            assigneeUserId: String? = nil,
            label: String? = nil,
            mergedIntoIssueId: String? = nil,
            mergedIntoTicketId: String? = nil,
            search: String? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.agentId = agentId
            self.conversationId = conversationId
            self.status = status
            self.sources = sources
            self.priorities = priorities
            self.sortBy = sortBy
            self.ownerUserId = ownerUserId
            self.assigneeUserId = assigneeUserId
            self.label = label
            self.mergedIntoIssueId = mergedIntoIssueId
            self.mergedIntoTicketId = mergedIntoTicketId
            self.search = search
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var title: String?
        public var qaComment: String?
        public var turnComments: [ElevenLabs.TurnCommentRequestModel]?
        public var priority: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create.Priority?

        public init(
            conversationId: String,
            title: String? = nil,
            qaComment: String? = nil,
            turnComments: [ElevenLabs.TurnCommentRequestModel]? = nil,
            priority: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create.Priority? = nil
        ) {
            self.conversationId = conversationId
            self.title = title
            self.qaComment = qaComment
            self.turnComments = turnComments
            self.priority = priority
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var qaComment: String?
        public var status: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Status?
        public var assigneeUserId: String?
        public var priority: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Priority?
        public var labels: [String]?

        public init(
            title: String? = nil,
            qaComment: String? = nil,
            status: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Status? = nil,
            assigneeUserId: String? = nil,
            priority: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Priority? = nil,
            labels: [String]? = nil
        ) {
            self.title = title
            self.qaComment = qaComment
            self.status = status
            self.assigneeUserId = assigneeUserId
            self.priority = priority
            self.labels = labels
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comments: Hashable, Sendable, JSON.Coded {
        public var comment: String

        public init(comment: String) {
            self.comment = comment
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var sourceIssueIds: [String]
        public var sourceTicketIds: [String]?

        public init(sourceIssueIds: [String], sourceTicketIds: [String]? = nil) {
            self.sourceIssueIds = sourceIssueIds
            self.sourceTicketIds = sourceTicketIds
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnComments: Hashable, Sendable, JSON.Coded {
        public var turnIndex: Int64
        public var comment: String

        public init(turnIndex: Int64, comment: String) {
            self.turnIndex = turnIndex
            self.comment = comment
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Sources {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.Priorities {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case inProgress = "in_progress"
        case resolved
        case cancelled
        case merged
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery {
    public enum Sources: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case qa
        case agent
        case manual
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery {
    public enum Priorities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case priority
        case lastReported = "last_reported"
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create.Priority {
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

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "in_progress": .inProgress
            case "resolved": .resolved
            case "cancelled": .cancelled
            case "merged": .merged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .inProgress: "in_progress"
        case .resolved: "resolved"
        case .cancelled: "cancelled"
        case .merged: "merged"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Priority {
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

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case resolved
        case cancelled
        case merged
        case other(String)
    }
}

extension ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}
