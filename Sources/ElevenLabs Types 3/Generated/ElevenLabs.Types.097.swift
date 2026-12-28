public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolApprovalStatus: Hashable, Sendable, JSON.Coded {
        public var toolId: String
        public var state: ElevenLabs.MCPToolApprovalStatus.State
        public var approvalPolicy: ElevenLabs.MCPToolApprovalStatus.ApprovalPolicy?
        public var approvedDefinition: ElevenLabs.MCPApprovedToolDefinition?

        public init(
            toolId: String,
            state: ElevenLabs.MCPToolApprovalStatus.State,
            approvalPolicy: ElevenLabs.MCPToolApprovalStatus.ApprovalPolicy? = nil,
            approvedDefinition: ElevenLabs.MCPApprovedToolDefinition? = nil
        ) {
            self.toolId = toolId
            self.state = state
            self.approvalPolicy = approvalPolicy
            self.approvedDefinition = approvedDefinition
        }
    }
}

extension ElevenLabs.MCPToolApprovalStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up_to_date": .upToDate
            case "needs_review": .needsReview
            case "not_approved": .notApproved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upToDate: "up_to_date"
        case .needsReview: "needs_review"
        case .notApproved: "not_approved"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolApprovalStatus.ApprovalPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_approved": .autoApproved
            case "requires_approval": .requiresApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApproved: "auto_approved"
        case .requiresApproval: "requires_approval"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolApprovalStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upToDate
        case needsReview
        case notApproved
        case other(String)
    }
}

extension ElevenLabs.MCPToolApprovalStatus {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproved
        case requiresApproval
        case other(String)
    }
}
