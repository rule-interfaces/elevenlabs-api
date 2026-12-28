public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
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

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MergeProposals: MergeProposals.Interface, Sendable {
        public protocol Interface {
            func list(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultAgentMergeProposalResponse
            func create(
                agentId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentMergeProposalResponseModel
            func get(agentId: String, mergeProposalId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse
            func update(
                agentId: String,
                mergeProposalId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse
            func reviews(
                agentId: String,
                mergeProposalId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse
            func comments(
                agentId: String,
                mergeProposalId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Comments
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse
            func merge(
                agentId: String,
                mergeProposalId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Merge
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        \.mergeProposalId
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        \.mergeProposalId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Reviews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        \.mergeProposalId
        "reviews"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Comments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        \.mergeProposalId
        "comments"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Comments.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "merge-proposals"
        \.mergeProposalId
        "merge"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Merge.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.Status?
        public var sourceBranchId: String?
        public var targetBranchId: String?
        public var search: String?
        public var pageSize: Int64?
        public var cursor: String?

        public init(
            status: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.Status? = nil,
            sourceBranchId: String? = nil,
            targetBranchId: String? = nil,
            search: String? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil
        ) {
            self.status = status
            self.sourceBranchId = sourceBranchId
            self.targetBranchId = targetBranchId
            self.search = search
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sourceBranchId: String
        public var targetBranchId: String
        public var title: String
        public var description: String?
        public var requestedReviewerUserIds: [String]?
        public var issueId: String?
        public var triageTicketId: String?

        public init(
            sourceBranchId: String,
            targetBranchId: String,
            title: String,
            description: String? = nil,
            requestedReviewerUserIds: [String]? = nil,
            issueId: String? = nil,
            triageTicketId: String? = nil
        ) {
            self.sourceBranchId = sourceBranchId
            self.targetBranchId = targetBranchId
            self.title = title
            self.description = description
            self.requestedReviewerUserIds = requestedReviewerUserIds
            self.issueId = issueId
            self.triageTicketId = triageTicketId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var requestedReviewerUserIds: [String]?
        public var close: Bool?

        public init(title: String? = nil, description: String? = nil, requestedReviewerUserIds: [String]? = nil, close: Bool? = nil) {
            self.title = title
            self.description = description
            self.requestedReviewerUserIds = requestedReviewerUserIds
            self.close = close
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviews: Hashable, Sendable, JSON.Coded {
        public var state: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.State
        public var comment: String?

        public init(state: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.State, comment: String? = nil) {
            self.state = state
            self.comment = comment
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comments: Hashable, Sendable, JSON.Coded {
        public var body: String

        public init(body: String) {
            self.body = body
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var archiveSourceBranch: Bool?
        public var force: Bool?

        public init(archiveSourceBranch: Bool? = nil, force: Bool? = nil) {
            self.archiveSourceBranch = archiveSourceBranch
            self.force = force
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case merged
        case closed
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case other(String)
    }
}
