public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
        package let toolName: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals {
    public func callAsFunction(_ toolName: String) -> ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals.Item { .init(contract: contract, mcpServerId: mcpServerId, toolName: toolName) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolApprovals.Item {
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolApprovals.delete(mcpServerId: self.mcpServerId, toolName: self.toolName)
    }
}
