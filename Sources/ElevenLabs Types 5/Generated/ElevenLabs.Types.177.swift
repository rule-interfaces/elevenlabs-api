public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMCategoryUsage: Hashable, Sendable, JSON.Coded {
        public var irreversibleGeneration: ElevenLabs.LLMUsageOutput?
        public var initiatedGeneration: ElevenLabs.LLMUsageOutput?

        public init(irreversibleGeneration: ElevenLabs.LLMUsageOutput? = nil, initiatedGeneration: ElevenLabs.LLMUsageOutput? = nil) {
            self.irreversibleGeneration = irreversibleGeneration
            self.initiatedGeneration = initiatedGeneration
        }
    }
}
