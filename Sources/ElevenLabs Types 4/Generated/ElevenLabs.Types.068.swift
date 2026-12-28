public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestToolCallParameter: Hashable, Sendable, JSON.Coded {
        public var eval: ElevenLabs.UnitTestToolCallParameter.Eval
        public var path: String

        public init(eval: ElevenLabs.UnitTestToolCallParameter.Eval, path: String) {
            self.eval = eval
            self.path = path
        }
    }
}

extension ElevenLabs.UnitTestToolCallParameter.Eval {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .llmParameterEvaluationStrategy(try ElevenLabs.LLMParameterEvaluationStrategy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("regex") { return .regexParameterEvaluationStrategy(try ElevenLabs.RegexParameterEvaluationStrategy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exact") { return .exactParameterEvaluationStrategy(try ElevenLabs.ExactParameterEvaluationStrategy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("anything") {
                    return .matchAnythingParameterEvaluationStrategy(try ElevenLabs.MatchAnythingParameterEvaluationStrategy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmParameterEvaluationStrategy(let value): try ElevenLabs.LLMParameterEvaluationStrategy.coder.json(value)
                case .regexParameterEvaluationStrategy(let value): try ElevenLabs.RegexParameterEvaluationStrategy.coder.json(value)
                case .exactParameterEvaluationStrategy(let value): try ElevenLabs.ExactParameterEvaluationStrategy.coder.json(value)
                case .matchAnythingParameterEvaluationStrategy(let value): try ElevenLabs.MatchAnythingParameterEvaluationStrategy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.UnitTestToolCallParameter {
    public enum Eval: Hashable, Sendable, JSON.Coded {
        indirect case llmParameterEvaluationStrategy(ElevenLabs.LLMParameterEvaluationStrategy)
        indirect case regexParameterEvaluationStrategy(ElevenLabs.RegexParameterEvaluationStrategy)
        indirect case exactParameterEvaluationStrategy(ElevenLabs.ExactParameterEvaluationStrategy)
        indirect case matchAnythingParameterEvaluationStrategy(ElevenLabs.MatchAnythingParameterEvaluationStrategy)
        case other(JSON)
    }
}
