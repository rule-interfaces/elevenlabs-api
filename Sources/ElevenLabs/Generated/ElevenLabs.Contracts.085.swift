public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct McpServer: Sendable {
        package let contract: ElevenLabsContracts.API
        package let mcpServerId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func mcpServer(_ mcpServerId: String) -> ElevenLabs.Path.V1.Convai.McpServer { .init(contract: contract, mcpServerId: mcpServerId) }
}

extension ElevenLabs.Path.V1.Convai.McpServer {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel { try await self.contract.v1.convai.mcpServers.get(mcpServerId: self.mcpServerId) }

    public func update(
        approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ApprovalPolicy? = nil,
        forcePreToolSpeech: Bool? = nil,
        preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.PreToolSpeech? = nil,
        disableInterruptions: Bool? = nil,
        interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.InterruptionMode? = nil,
        toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSound? = nil,
        toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSoundBehavior? = nil,
        executionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ExecutionMode? = nil,
        largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
        responseTimeoutSecs: Int64? = nil,
        requestHeaders: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestHeaders]? = nil,
        requestMeta: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestMeta]? = nil,
        disableCompression: Bool? = nil,
        secretToken: ElevenLabs.ConvAISecretLocator? = nil,
        authConnection: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.AuthConnection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.update(
            mcpServerId: self.mcpServerId,
            ElevenLabsContracts2.V1.Convai.McpServers.Request.Update(
                approvalPolicy: approvalPolicy,
                forcePreToolSpeech: forcePreToolSpeech,
                preToolSpeech: preToolSpeech,
                disableInterruptions: disableInterruptions,
                interruptionMode: interruptionMode,
                toolCallSound: toolCallSound,
                toolCallSoundBehavior: toolCallSoundBehavior,
                executionMode: executionMode,
                largeResultHandling: largeResultHandling,
                responseTimeoutSecs: responseTimeoutSecs,
                requestHeaders: requestHeaders,
                requestMeta: requestMeta,
                disableCompression: disableCompression,
                secretToken: secretToken,
                authConnection: authConnection
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.mcpServers.delete(mcpServerId: self.mcpServerId) }
}
