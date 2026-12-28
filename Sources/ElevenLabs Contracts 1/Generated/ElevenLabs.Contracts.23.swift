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

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TriageTickets: TriageTickets.Interface, Sendable {
        public protocol Interface {
            var assignableUsers: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.AssignableUsers { get }
            func list(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentIssuesPageResponseModel
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "triage-tickets"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "triage-tickets"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var conversationId: String?
        public var status: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Status?
        public var sources: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Sources]?
        public var priorities: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Priorities]?
        public var sortBy: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.SortBy?
        public var ownerUserId: String?
        public var assigneeUserId: String?
        public var label: String?
        public var mergedIntoIssueId: String?
        public var mergedIntoTicketId: String?
        public var search: String?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            conversationId: String? = nil,
            status: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Status? = nil,
            sources: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Sources]? = nil,
            priorities: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Priorities]? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.SortBy? = nil,
            ownerUserId: String? = nil,
            assigneeUserId: String? = nil,
            label: String? = nil,
            mergedIntoIssueId: String? = nil,
            mergedIntoTicketId: String? = nil,
            search: String? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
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

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var qaComment: String
        public var title: String?
        public var priority: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.Priority?

        public init(qaComment: String, title: String? = nil, priority: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.Priority? = nil) {
            self.qaComment = qaComment
            self.title = title
            self.priority = priority
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Sources {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Priorities {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case inProgress = "in_progress"
        case resolved
        case cancelled
        case merged
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery {
    public enum Sources: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case qa
        case agent
        case manual
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery {
    public enum Priorities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case priority
        case lastReported = "last_reported"
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.Priority {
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

extension ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}
