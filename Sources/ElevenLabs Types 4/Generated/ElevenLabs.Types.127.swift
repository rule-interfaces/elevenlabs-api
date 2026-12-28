public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMUsageOutput: Hashable, Sendable, JSON.Coded {
        public var modelUsage: [String: ElevenLabs.LLMInputOutputTokensUsage]?

        public init(modelUsage: [String: ElevenLabs.LLMInputOutputTokensUsage]? = nil) {
            self.modelUsage = modelUsage
        }
    }
}
