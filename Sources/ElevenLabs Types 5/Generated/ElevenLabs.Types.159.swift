public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationInitiationClientDataInternal: Hashable, Sendable, JSON.Coded {
        public var conversationConfigOverride: ElevenLabs.ConversationConfigClientOverrideOutput?
        public var customLlmExtraBody: JSON?
        public var userId: String?
        public var sourceInfo: ElevenLabs.ConversationInitiationSourceInfo?
        public var branchId: String?
        public var environment: String?
        public var startingWorkflowNodeId: String?
        public var procedureIds: [String]?
        public var startProcedureIds: [String]?
        public var dynamicVariables: [String: JSON]?
        public var toolMockConfig: ElevenLabs.OrchestratorToolMockBehaviorConfig?
        public var toolMockOverrides: [String: [ElevenLabs.ToolResponseMockConfigOutput]]?

        public init(
            conversationConfigOverride: ElevenLabs.ConversationConfigClientOverrideOutput? = nil,
            customLlmExtraBody: JSON? = nil,
            userId: String? = nil,
            sourceInfo: ElevenLabs.ConversationInitiationSourceInfo? = nil,
            branchId: String? = nil,
            environment: String? = nil,
            startingWorkflowNodeId: String? = nil,
            procedureIds: [String]? = nil,
            startProcedureIds: [String]? = nil,
            dynamicVariables: [String: JSON]? = nil,
            toolMockConfig: ElevenLabs.OrchestratorToolMockBehaviorConfig? = nil,
            toolMockOverrides: [String: [ElevenLabs.ToolResponseMockConfigOutput]]? = nil
        ) {
            self.conversationConfigOverride = conversationConfigOverride
            self.customLlmExtraBody = customLlmExtraBody
            self.userId = userId
            self.sourceInfo = sourceInfo
            self.branchId = branchId
            self.environment = environment
            self.startingWorkflowNodeId = startingWorkflowNodeId
            self.procedureIds = procedureIds
            self.startProcedureIds = startProcedureIds
            self.dynamicVariables = dynamicVariables
            self.toolMockConfig = toolMockConfig
            self.toolMockOverrides = toolMockOverrides
        }
    }
}
