public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIssueResponseModel: Hashable, Sendable, JSON.Coded {
        public var issueId: String
        public var agentqaTicketId: String
        public var workspaceId: String
        public var ownerUserId: String
        public var agentId: String
        public var needsClustering: Bool
        public var labels: [String]
        public var conversationIds: [String]
        public var comments: [ElevenLabs.IssueCommentResponseModel]
        public var ticketComments: [ElevenLabs.IssueCommentResponseModel]
        public var turnComments: [ElevenLabs.TurnCommentResponseModel]
        public var status: ElevenLabs.AgentIssueResponseModel.Status
        public var priorityChanges: [ElevenLabs.IssuePriorityChangeResponseModel]
        public var statusChanges: [ElevenLabs.IssueStatusChangeResponseModel]
        public var source: ElevenLabs.AgentIssueResponseModel.Source
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var title: String?
        public var issueType: JSON?
        public var firstSeenUnixSecs: Int64?
        public var lastSeenUnixSecs: Int64?
        public var qaComment: String?
        public var priority: ElevenLabs.AgentIssueResponseModel.Priority?
        public var mergedIntoIssueId: String?
        public var mergedIntoTicketId: String?
        public var assigneeUserId: String?
        public var searchMatch: ElevenLabs.IssueSearchMatchResponseModel?

        public init(
            issueId: String,
            agentqaTicketId: String,
            workspaceId: String,
            ownerUserId: String,
            agentId: String,
            needsClustering: Bool,
            labels: [String],
            conversationIds: [String],
            comments: [ElevenLabs.IssueCommentResponseModel],
            ticketComments: [ElevenLabs.IssueCommentResponseModel],
            turnComments: [ElevenLabs.TurnCommentResponseModel],
            status: ElevenLabs.AgentIssueResponseModel.Status,
            priorityChanges: [ElevenLabs.IssuePriorityChangeResponseModel],
            statusChanges: [ElevenLabs.IssueStatusChangeResponseModel],
            source: ElevenLabs.AgentIssueResponseModel.Source,
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            title: String? = nil,
            issueType: JSON? = nil,
            firstSeenUnixSecs: Int64? = nil,
            lastSeenUnixSecs: Int64? = nil,
            qaComment: String? = nil,
            priority: ElevenLabs.AgentIssueResponseModel.Priority? = nil,
            mergedIntoIssueId: String? = nil,
            mergedIntoTicketId: String? = nil,
            assigneeUserId: String? = nil,
            searchMatch: ElevenLabs.IssueSearchMatchResponseModel? = nil
        ) {
            self.issueId = issueId
            self.agentqaTicketId = agentqaTicketId
            self.workspaceId = workspaceId
            self.ownerUserId = ownerUserId
            self.agentId = agentId
            self.needsClustering = needsClustering
            self.labels = labels
            self.conversationIds = conversationIds
            self.comments = comments
            self.ticketComments = ticketComments
            self.turnComments = turnComments
            self.status = status
            self.priorityChanges = priorityChanges
            self.statusChanges = statusChanges
            self.source = source
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.title = title
            self.issueType = issueType
            self.firstSeenUnixSecs = firstSeenUnixSecs
            self.lastSeenUnixSecs = lastSeenUnixSecs
            self.qaComment = qaComment
            self.priority = priority
            self.mergedIntoIssueId = mergedIntoIssueId
            self.mergedIntoTicketId = mergedIntoTicketId
            self.assigneeUserId = assigneeUserId
            self.searchMatch = searchMatch
        }
    }
}

extension ElevenLabs.AgentIssueResponseModel.Status {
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

extension ElevenLabs.AgentIssueResponseModel.Priority {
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

extension ElevenLabs.AgentIssueResponseModel.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qa": .qa
            case "agent": .agent
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qa: "qa"
        case .agent: "agent"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentIssueResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case resolved
        case cancelled
        case merged
        case other(String)
    }
}

extension ElevenLabs.AgentIssueResponseModel {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension ElevenLabs.AgentIssueResponseModel {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qa
        case agent
        case manual
        case other(String)
    }
}
