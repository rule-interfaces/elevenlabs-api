public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.McpServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToolApprovals: ToolApprovals.Interface, Sendable {
        public protocol Interface {
            func create(mcpServerId: String, _ request: ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func delete(mcpServerId: String, toolName: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-approvals"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-approvals"
        \.toolName
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var toolDescription: String
        public var inputSchema: JSON?
        public var approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.ApprovalPolicy?

        public init(toolName: String, toolDescription: String, inputSchema: JSON? = nil, approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.ApprovalPolicy? = nil) {
            self.toolName = toolName
            self.toolDescription = toolDescription
            self.inputSchema = inputSchema
            self.approvalPolicy = approvalPolicy
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.ApprovalPolicy {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproved
        case requiresApproval
        case other(String)
    }
}
