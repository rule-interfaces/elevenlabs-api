public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEdgeModelInput: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        public var forwardCondition: ElevenLabs.WorkflowEdgeModelInput.ForwardCondition?
        public var backwardCondition: ElevenLabs.WorkflowEdgeModelInput.BackwardCondition?
        public var reroutes: [ElevenLabs.PositionInput]?

        public init(
            source: String,
            target: String,
            forwardCondition: ElevenLabs.WorkflowEdgeModelInput.ForwardCondition? = nil,
            backwardCondition: ElevenLabs.WorkflowEdgeModelInput.BackwardCondition? = nil,
            reroutes: [ElevenLabs.PositionInput]? = nil
        ) {
            self.source = source
            self.target = target
            self.forwardCondition = forwardCondition
            self.backwardCondition = backwardCondition
            self.reroutes = reroutes
        }
    }
}

extension ElevenLabs.WorkflowEdgeModelInput.ForwardCondition {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .workflowLlmConditionModelInput(try ElevenLabs.WorkflowLLMConditionModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("result") { return .workflowResultConditionModelInput(try ElevenLabs.WorkflowResultConditionModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("expression") {
                    return .workflowExpressionConditionModelInput(try ElevenLabs.WorkflowExpressionConditionModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unconditional") { return .workflowUnconditionalModelInput(try ElevenLabs.WorkflowUnconditionalModelInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowUnconditionalModelInput(let value): try ElevenLabs.WorkflowUnconditionalModelInput.coder.json(value)
                case .workflowLlmConditionModelInput(let value): try ElevenLabs.WorkflowLLMConditionModelInput.coder.json(value)
                case .workflowResultConditionModelInput(let value): try ElevenLabs.WorkflowResultConditionModelInput.coder.json(value)
                case .workflowExpressionConditionModelInput(let value): try ElevenLabs.WorkflowExpressionConditionModelInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowEdgeModelInput.BackwardCondition {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") { return .workflowLlmConditionModelInput(try ElevenLabs.WorkflowLLMConditionModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("result") { return .workflowResultConditionModelInput(try ElevenLabs.WorkflowResultConditionModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("expression") {
                    return .workflowExpressionConditionModelInput(try ElevenLabs.WorkflowExpressionConditionModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unconditional") { return .workflowUnconditionalModelInput(try ElevenLabs.WorkflowUnconditionalModelInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowUnconditionalModelInput(let value): try ElevenLabs.WorkflowUnconditionalModelInput.coder.json(value)
                case .workflowLlmConditionModelInput(let value): try ElevenLabs.WorkflowLLMConditionModelInput.coder.json(value)
                case .workflowResultConditionModelInput(let value): try ElevenLabs.WorkflowResultConditionModelInput.coder.json(value)
                case .workflowExpressionConditionModelInput(let value): try ElevenLabs.WorkflowExpressionConditionModelInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowEdgeModelInput {
    public enum ForwardCondition: Hashable, Sendable, JSON.Coded {
        indirect case workflowUnconditionalModelInput(ElevenLabs.WorkflowUnconditionalModelInput)
        indirect case workflowLlmConditionModelInput(ElevenLabs.WorkflowLLMConditionModelInput)
        indirect case workflowResultConditionModelInput(ElevenLabs.WorkflowResultConditionModelInput)
        indirect case workflowExpressionConditionModelInput(ElevenLabs.WorkflowExpressionConditionModelInput)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowEdgeModelInput {
    public enum BackwardCondition: Hashable, Sendable, JSON.Coded {
        indirect case workflowUnconditionalModelInput(ElevenLabs.WorkflowUnconditionalModelInput)
        indirect case workflowLlmConditionModelInput(ElevenLabs.WorkflowLLMConditionModelInput)
        indirect case workflowResultConditionModelInput(ElevenLabs.WorkflowResultConditionModelInput)
        indirect case workflowExpressionConditionModelInput(ElevenLabs.WorkflowExpressionConditionModelInput)
        case other(JSON)
    }
}
