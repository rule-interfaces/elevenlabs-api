public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegexParameterEvaluationStrategy: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.RegexParameterEvaluationStrategy.TypeValue
        public var pattern: String

        public init(pattern: String) {
            self.pattern = pattern
            self.type = .regex
        }

        private init(type: ElevenLabs.RegexParameterEvaluationStrategy.TypeValue, pattern: String) {
            self.type = type
            self.pattern = pattern
        }
    }
}

extension ElevenLabs.RegexParameterEvaluationStrategy.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.RegexParameterEvaluationStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}
