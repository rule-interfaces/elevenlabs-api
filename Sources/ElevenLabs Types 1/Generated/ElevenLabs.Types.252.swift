public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExactParameterEvaluationStrategy: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ExactParameterEvaluationStrategy.TypeValue
        public var expectedValue: String

        public init(expectedValue: String) {
            self.expectedValue = expectedValue
            self.type = .exact
        }

        private init(type: ElevenLabs.ExactParameterEvaluationStrategy.TypeValue, expectedValue: String) {
            self.type = type
            self.expectedValue = expectedValue
        }
    }
}

extension ElevenLabs.ExactParameterEvaluationStrategy.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ExactParameterEvaluationStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exact
    }
}
