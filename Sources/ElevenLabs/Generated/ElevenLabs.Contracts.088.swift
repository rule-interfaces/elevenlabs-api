public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai.McpServer {
    public struct ToolApprovals: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer {
    public var toolApprovals: ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals { .init(contract: contract, mcpServerId: mcpServerId) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals {
    public func create(
        toolName: String,
        toolDescription: String,
        inputSchema: JSON? = nil,
        approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create.ApprovalPolicy? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolApprovals.create(
            mcpServerId: self.mcpServerId,
            ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals.Request.Create(toolName: toolName, toolDescription: toolDescription, inputSchema: inputSchema, approvalPolicy: approvalPolicy)
        )
    }
}
