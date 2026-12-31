public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types_1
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
        environment: String? = nil,
        forcePreToolSpeech: Bool? = nil,
        preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.PreToolSpeech? = nil,
        disableInterruptions: Bool? = nil,
        interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InterruptionMode? = nil,
        toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound? = nil,
        toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSoundBehavior? = nil,
        executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ExecutionMode? = nil,
        largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
        responseTimeoutSecs: Int64? = nil,
        assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
        inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InputOverrides]? = nil,
        responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.update(
            mcpServerId: self.mcpServerId,
            toolName: self.toolName,
            ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.UpdateQuery(environment: environment),
            ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update(
                forcePreToolSpeech: forcePreToolSpeech,
                preToolSpeech: preToolSpeech,
                disableInterruptions: disableInterruptions,
                interruptionMode: interruptionMode,
                toolCallSound: toolCallSound,
                toolCallSoundBehavior: toolCallSoundBehavior,
                executionMode: executionMode,
                largeResultHandling: largeResultHandling,
                responseTimeoutSecs: responseTimeoutSecs,
                assignments: assignments,
                inputOverrides: inputOverrides,
                responseMocks: responseMocks
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.delete(mcpServerId: self.mcpServerId, toolName: self.toolName)
    }
}
