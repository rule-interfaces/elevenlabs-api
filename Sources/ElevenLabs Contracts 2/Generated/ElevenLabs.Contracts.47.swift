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
    public struct ApprovalPolicy: ApprovalPolicy.Interface, Sendable {
        public protocol Interface {
            func update(mcpServerId: String, _ request: ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/mcp-servers"
        \.mcpServerId
        "approval-policy"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.ApprovalPolicy

        public init(approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.ApprovalPolicy) {
            self.approvalPolicy = approvalPolicy
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.ApprovalPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_approve_all": .autoApproveAll
            case "require_approval_all": .requireApprovalAll
            case "require_approval_per_tool": .requireApprovalPerTool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApproveAll: "auto_approve_all"
        case .requireApprovalAll: "require_approval_all"
        case .requireApprovalPerTool: "require_approval_per_tool"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproveAll
        case requireApprovalAll
        case requireApprovalPerTool
        case other(String)
    }
}
