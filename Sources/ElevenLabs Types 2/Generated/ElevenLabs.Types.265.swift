public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var firstMessage: Bool?
        public var language: Bool?
        public var maxConversationDurationMessage: Bool?
        public var prompt: ElevenLabs.PromptAgentAPIModelOverrideConfig?

        public init(firstMessage: Bool? = nil, language: Bool? = nil, maxConversationDurationMessage: Bool? = nil, prompt: ElevenLabs.PromptAgentAPIModelOverrideConfig? = nil) {
            self.firstMessage = firstMessage
            self.language = language
            self.maxConversationDurationMessage = maxConversationDurationMessage
            self.prompt = prompt
        }
    }
}
