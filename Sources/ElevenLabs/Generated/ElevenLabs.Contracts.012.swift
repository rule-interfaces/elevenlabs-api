public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai {
    public struct McpServers: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var mcpServers: ElevenLabs.Path.V1.Convai.McpServers { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.McpServers {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServersResponseModel { try await self.contract.v1.convai.mcpServers.list() }

    public func create(config: ElevenLabs.MCPServerConfigInput) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.create(ElevenLabsContracts2.V1.Convai.McpServers.Request.Create(config: config))
    }
}
