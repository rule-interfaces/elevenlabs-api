public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEdgeModelOutput: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        public var reroutes: [ElevenLabs.PositionOutput]
        public var forwardCondition: ElevenLabs.WorkflowEdgeModelOutput.ForwardCondition?
        public var backwardCondition: ElevenLabs.WorkflowEdgeModelOutput.BackwardCondition?

        public init(
            source: String,
            target: String,
            reroutes: [ElevenLabs.PositionOutput],
            forwardCondition: ElevenLabs.WorkflowEdgeModelOutput.ForwardCondition? = nil,
            backwardCondition: ElevenLabs.WorkflowEdgeModelOutput.BackwardCondition? = nil
        ) {
            self.source = source
            self.target = target
            self.reroutes = reroutes
            self.forwardCondition = forwardCondition
            self.backwardCondition = backwardCondition
        }
    }
}

extension ElevenLabs.WorkflowEdgeModelOutput.ForwardCondition {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .workflowLlmConditionModelOutput(try ElevenLabs.WorkflowLLMConditionModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("result") { return .workflowResultConditionModelOutput(try ElevenLabs.WorkflowResultConditionModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("expression") {
                    return .workflowExpressionConditionModelOutput(try ElevenLabs.WorkflowExpressionConditionModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unconditional") { return .workflowUnconditionalModelOutput(try ElevenLabs.WorkflowUnconditionalModelOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowUnconditionalModelOutput(let value): try ElevenLabs.WorkflowUnconditionalModelOutput.coder.json(value)
                case .workflowLlmConditionModelOutput(let value): try ElevenLabs.WorkflowLLMConditionModelOutput.coder.json(value)
                case .workflowResultConditionModelOutput(let value): try ElevenLabs.WorkflowResultConditionModelOutput.coder.json(value)
                case .workflowExpressionConditionModelOutput(let value): try ElevenLabs.WorkflowExpressionConditionModelOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowEdgeModelOutput.BackwardCondition {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .workflowLlmConditionModelOutput(try ElevenLabs.WorkflowLLMConditionModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("result") { return .workflowResultConditionModelOutput(try ElevenLabs.WorkflowResultConditionModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("expression") {
                    return .workflowExpressionConditionModelOutput(try ElevenLabs.WorkflowExpressionConditionModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unconditional") { return .workflowUnconditionalModelOutput(try ElevenLabs.WorkflowUnconditionalModelOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowUnconditionalModelOutput(let value): try ElevenLabs.WorkflowUnconditionalModelOutput.coder.json(value)
                case .workflowLlmConditionModelOutput(let value): try ElevenLabs.WorkflowLLMConditionModelOutput.coder.json(value)
                case .workflowResultConditionModelOutput(let value): try ElevenLabs.WorkflowResultConditionModelOutput.coder.json(value)
                case .workflowExpressionConditionModelOutput(let value): try ElevenLabs.WorkflowExpressionConditionModelOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowEdgeModelOutput {
    public enum ForwardCondition: Hashable, Sendable, JSON.Coded {
        indirect case workflowUnconditionalModelOutput(ElevenLabs.WorkflowUnconditionalModelOutput)
        indirect case workflowLlmConditionModelOutput(ElevenLabs.WorkflowLLMConditionModelOutput)
        indirect case workflowResultConditionModelOutput(ElevenLabs.WorkflowResultConditionModelOutput)
        indirect case workflowExpressionConditionModelOutput(ElevenLabs.WorkflowExpressionConditionModelOutput)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowEdgeModelOutput {
    public enum BackwardCondition: Hashable, Sendable, JSON.Coded {
        indirect case workflowUnconditionalModelOutput(ElevenLabs.WorkflowUnconditionalModelOutput)
        indirect case workflowLlmConditionModelOutput(ElevenLabs.WorkflowLLMConditionModelOutput)
        indirect case workflowResultConditionModelOutput(ElevenLabs.WorkflowResultConditionModelOutput)
        indirect case workflowExpressionConditionModelOutput(ElevenLabs.WorkflowExpressionConditionModelOutput)
        case other(JSON)
    }
}
