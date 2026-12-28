public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMParameterEvaluationStrategy: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.LLMParameterEvaluationStrategy.TypeValue
        public var description: String

        public init(description: String) {
            self.description = description
            self.type = .llm
        }

        private init(type: ElevenLabs.LLMParameterEvaluationStrategy.TypeValue, description: String) {
            self.type = type
            self.description = description
        }
    }
}

extension ElevenLabs.LLMParameterEvaluationStrategy.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.LLMParameterEvaluationStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
