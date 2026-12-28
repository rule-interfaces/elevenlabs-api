public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchAnythingParameterEvaluationStrategy: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.MatchAnythingParameterEvaluationStrategy.TypeValue

        public init() {
            self.type = .anything
        }

        private init(type: ElevenLabs.MatchAnythingParameterEvaluationStrategy.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.MatchAnythingParameterEvaluationStrategy.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.MatchAnythingParameterEvaluationStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anything
    }
}
