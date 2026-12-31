public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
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
        toolName: String,
        environment: String? = nil,
        forcePreToolSpeech: Bool? = nil,
        preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.PreToolSpeech? = nil,
        disableInterruptions: Bool? = nil,
        interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InterruptionMode? = nil,
        toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound? = nil,
        toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSoundBehavior? = nil,
        executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ExecutionMode? = nil,
        largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
        responseTimeoutSecs: Int64? = nil,
        assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
        inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InputOverrides]? = nil,
        responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel {
        try await self.contract.v1.convai.mcpServers.toolConfigs.create(
            mcpServerId: self.mcpServerId,
            ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.CreateQuery(environment: environment),
            ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create(
                toolName: toolName,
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
}
