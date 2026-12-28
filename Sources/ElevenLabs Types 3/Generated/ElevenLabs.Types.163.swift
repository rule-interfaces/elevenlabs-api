public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMInputOutputTokensUsage: Hashable, Sendable, JSON.Coded {
        public var input: ElevenLabs.LLMTokensCategoryUsage?
        public var inputCacheRead: ElevenLabs.LLMTokensCategoryUsage?
        public var inputCacheWrite: ElevenLabs.LLMTokensCategoryUsage?
        public var outputTotal: ElevenLabs.LLMTokensCategoryUsage?
        public var outputTotalReasoningPortion: ElevenLabs.LLMTokensCategoryUsage?

        public init(
            input: ElevenLabs.LLMTokensCategoryUsage? = nil,
            inputCacheRead: ElevenLabs.LLMTokensCategoryUsage? = nil,
            inputCacheWrite: ElevenLabs.LLMTokensCategoryUsage? = nil,
            outputTotal: ElevenLabs.LLMTokensCategoryUsage? = nil,
            outputTotalReasoningPortion: ElevenLabs.LLMTokensCategoryUsage? = nil
        ) {
            self.input = input
            self.inputCacheRead = inputCacheRead
            self.inputCacheWrite = inputCacheWrite
            self.outputTotal = outputTotal
            self.outputTotalReasoningPortion = outputTotalReasoningPortion
        }
    }
}
