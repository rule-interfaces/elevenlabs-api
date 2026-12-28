public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdhocAgentConfigOverrideForTestRequestModel: Hashable, Sendable, JSON.Coded {
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput?
        public var platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel?
        public var workflow: ElevenLabs.AgentWorkflowRequestModel?

        @inline(never)
        public init(
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput? = nil,
            platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel? = nil,
            workflow: ElevenLabs.AgentWorkflowRequestModel? = nil
        ) {
            self.conversationConfig = conversationConfig
            self.platformSettings = platformSettings
            self.workflow = workflow
        }
    }
}
