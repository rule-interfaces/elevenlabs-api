public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolApprovalHash: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var toolHash: String
        public var approvalPolicy: ElevenLabs.MCPToolApprovalHash.ApprovalPolicy?

        public init(toolName: String, toolHash: String, approvalPolicy: ElevenLabs.MCPToolApprovalHash.ApprovalPolicy? = nil) {
            self.toolName = toolName
            self.toolHash = toolHash
            self.approvalPolicy = approvalPolicy
        }
    }
}

extension ElevenLabs.MCPToolApprovalHash.ApprovalPolicy {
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

extension ElevenLabs.MCPToolApprovalHash {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproved
        case requiresApproval
        case other(String)
    }
}
