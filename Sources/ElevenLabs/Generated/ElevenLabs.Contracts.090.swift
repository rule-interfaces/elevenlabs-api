public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.McpServer {
    public struct ToolConfigs: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer {
    public var toolConfigs: ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs { .init(contract: contract, mcpServerId: mcpServerId) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ToolConfigs {
    public func create(
        _ query: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.CreateQuery,
        _ request: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.create(mcpServerId: self.mcpServerId, query, request)
    }
}
