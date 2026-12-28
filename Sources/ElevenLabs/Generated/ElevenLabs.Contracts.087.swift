public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.McpServer {
    public struct ApprovalPolicy: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
    }
}

extension ElevenLabs.Path.V1.Convai.McpServer {
    public var approvalPolicy: ElevenLabs.Path.V1.Convai.McpServer.ApprovalPolicy { .init(contract: contract, mcpServerId: mcpServerId) }
}

extension ElevenLabs.Path.V1.Convai.McpServer.ApprovalPolicy {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update.ApprovalPolicy) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.approvalPolicy.update(
            mcpServerId: self.mcpServerId,
            ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy.Request.Update(approvalPolicy: approvalPolicy)
        )
    }
}
