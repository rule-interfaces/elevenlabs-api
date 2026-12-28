public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.McpServer {
    public struct Tools: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer {
    public var tools: ElevenLabs.Path.V1.Convai.McpServer.Tools { .init(contract: contract, mcpServerId: mcpServerId) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.Tools {
    public func list(environment: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ListMCPToolsResponseModel {
        try await self.contract.v1.convai.mcpServers.tools.list(mcpServerId: self.mcpServerId, ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request.ListQuery(environment: environment))
    }
}
