public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeProposalReview: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var state: ElevenLabs.MergeProposalReview.State
        public var submittedAt: Int64
        public var comment: String?
        public var reviewerRole: ElevenLabs.MergeProposalReview.ReviewerRole?

        public init(userId: String, state: ElevenLabs.MergeProposalReview.State, submittedAt: Int64, comment: String? = nil, reviewerRole: ElevenLabs.MergeProposalReview.ReviewerRole? = nil) {
            self.userId = userId
            self.state = state
            self.submittedAt = submittedAt
            self.comment = comment
            self.reviewerRole = reviewerRole
        }
    }
}

extension ElevenLabs.MergeProposalReview.State {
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

extension ElevenLabs.MergeProposalReview.ReviewerRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MergeProposalReview {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case other(String)
    }
}

extension ElevenLabs.MergeProposalReview {
    public enum ReviewerRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
