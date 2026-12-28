public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSimulationSpecification: Hashable, Sendable, JSON.Coded {
        public var simulatedUserConfig: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelInput>
        public var toolMockConfig: [String: ElevenLabs.ToolMockConfig]?
        public var partialConversationHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput]?
        public var dynamicVariables: JSON?

        public init(
            simulatedUserConfig: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelInput>,
            toolMockConfig: [String: ElevenLabs.ToolMockConfig]? = nil,
            partialConversationHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput]? = nil,
            dynamicVariables: JSON? = nil
        ) {
            self.simulatedUserConfig = simulatedUserConfig
            self.toolMockConfig = toolMockConfig
            self.partialConversationHistory = partialConversationHistory
            self.dynamicVariables = dynamicVariables
        }
    }
}
