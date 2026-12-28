public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentConfigOverrideInput: Hashable, Sendable, JSON.Coded {
        public var firstMessage: String?
        public var language: String?
        public var maxConversationDurationMessage: String?
        public var prompt: ElevenLabs.PromptAgentAPIModelOverrideInput?

        public init(firstMessage: String? = nil, language: String? = nil, maxConversationDurationMessage: String? = nil, prompt: ElevenLabs.PromptAgentAPIModelOverrideInput? = nil) {
            self.firstMessage = firstMessage
            self.language = language
            self.maxConversationDurationMessage = maxConversationDurationMessage
            self.prompt = prompt
        }
    }
}
