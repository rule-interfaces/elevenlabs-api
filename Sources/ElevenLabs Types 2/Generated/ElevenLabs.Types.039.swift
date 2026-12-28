public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMergeProposalResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var agentId: String
        public var sourceBranchId: String
        public var targetBranchId: String
        public var sourceTipVersionIdAtCreation: String
        public var title: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?
        public var requestedReviewerUserIds: [String]?
        public var reviews: [ElevenLabs.MergeProposalReview]?
        public var comments: [ElevenLabs.MergeProposalComment]?
        public var outcome: ElevenLabs.AgentMergeProposalResponse.Outcome?
        public var authorUserId: String?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?

        public init(
            id: String,
            agentId: String,
            sourceBranchId: String,
            targetBranchId: String,
            sourceTipVersionIdAtCreation: String,
            title: String,
            createdAt: Int64,
            updatedAt: Int64,
            description: String? = nil,
            requestedReviewerUserIds: [String]? = nil,
            reviews: [ElevenLabs.MergeProposalReview]? = nil,
            comments: [ElevenLabs.MergeProposalComment]? = nil,
            outcome: ElevenLabs.AgentMergeProposalResponse.Outcome? = nil,
            authorUserId: String? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil
        ) {
            self.id = id
            self.agentId = agentId
            self.sourceBranchId = sourceBranchId
            self.targetBranchId = targetBranchId
            self.sourceTipVersionIdAtCreation = sourceTipVersionIdAtCreation
            self.title = title
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.requestedReviewerUserIds = requestedReviewerUserIds
            self.reviews = reviews
            self.comments = comments
            self.outcome = outcome
            self.authorUserId = authorUserId
            self.accessInfo = accessInfo
        }
    }
}

extension ElevenLabs.AgentMergeProposalResponse.Outcome {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("merged") { return .mergedOutcome(try ElevenLabs.MergedOutcome.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("closed") { return .closedOutcome(try ElevenLabs.ClosedOutcome.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("open") { return .openOutcome(try ElevenLabs.OpenOutcome.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openOutcome(let value): try ElevenLabs.OpenOutcome.coder.json(value)
                case .mergedOutcome(let value): try ElevenLabs.MergedOutcome.coder.json(value)
                case .closedOutcome(let value): try ElevenLabs.ClosedOutcome.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AgentMergeProposalResponse {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case openOutcome(ElevenLabs.OpenOutcome)
        indirect case mergedOutcome(ElevenLabs.MergedOutcome)
        indirect case closedOutcome(ElevenLabs.ClosedOutcome)
        case other(JSON)
    }
}
