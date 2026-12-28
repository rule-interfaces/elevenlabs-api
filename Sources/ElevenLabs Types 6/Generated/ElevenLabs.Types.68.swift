public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentConfigAPIModelOutput: Hashable, Sendable, JSON.Coded {
        public var firstMessage: String?
        public var language: String?
        public var hinglishMode: Bool?
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfigOutput?
        public var disableFirstMessageInterruptions: Bool?
        public var maxConversationDurationMessage: String?
        public var textBehaviorOverrides: [String: ElevenLabs.BehaviorOverride]?
        public var subagentConfig: ElevenLabs.SubagentConfigOutput?
        public var prompt: ElevenLabs.PromptAgentAPIModelOutput?

        @inline(never)
        public init(
            firstMessage: String? = nil,
            language: String? = nil,
            hinglishMode: Bool? = nil,
            dynamicVariables: ElevenLabs.DynamicVariablesConfigOutput? = nil,
            disableFirstMessageInterruptions: Bool? = nil,
            maxConversationDurationMessage: String? = nil,
            textBehaviorOverrides: [String: ElevenLabs.BehaviorOverride]? = nil,
            subagentConfig: ElevenLabs.SubagentConfigOutput? = nil,
            prompt: ElevenLabs.PromptAgentAPIModelOutput? = nil
        ) {
            self.firstMessage = firstMessage
            self.language = language
            self.hinglishMode = hinglishMode
            self.dynamicVariables = dynamicVariables
            self.disableFirstMessageInterruptions = disableFirstMessageInterruptions
            self.maxConversationDurationMessage = maxConversationDurationMessage
            self.textBehaviorOverrides = textBehaviorOverrides
            self.subagentConfig = subagentConfig
            self.prompt = prompt
        }
    }
}
