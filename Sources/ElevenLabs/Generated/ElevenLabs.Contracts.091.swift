public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
        package let toolName: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs {
    public func callAsFunction(_ toolName: String) -> ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs.Item { .init(contract: contract, mcpServerId: mcpServerId, toolName: toolName) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs.Item {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPToolConfigOverrideOutput {
        try await self.contract.v1.convai.mcpServers.toolConfigs.get(mcpServerId: self.mcpServerId, toolName: self.toolName)
    }

    public func update(
        _ query: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.UpdateQuery,
        _ request: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.update(mcpServerId: self.mcpServerId, toolName: self.toolName, query, request)
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.delete(mcpServerId: self.mcpServerId, toolName: self.toolName)
    }
}
