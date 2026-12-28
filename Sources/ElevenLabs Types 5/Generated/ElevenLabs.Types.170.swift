public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolResponseModelInput: Hashable, Sendable, JSON.Coded {
        public var steps: [ElevenLabs.WorkflowToolResponseModelInput.Steps]?

        public init(steps: [ElevenLabs.WorkflowToolResponseModelInput.Steps]? = nil) {
            self.steps = steps
        }
    }
}

extension ElevenLabs.WorkflowToolResponseModelInput.Steps {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("nested_tools") {
                    return .workflowToolNestedToolsStepModelInput(try ElevenLabs.WorkflowToolNestedToolsStepModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("edge") { return .workflowToolEdgeStepModel(try ElevenLabs.WorkflowToolEdgeStepModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("max_iterations_exceeded") {
                    return .workflowToolMaxIterationsExceededStepModel(try ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowToolEdgeStepModel(let value): try ElevenLabs.WorkflowToolEdgeStepModel.coder.json(value)
                case .workflowToolNestedToolsStepModelInput(let value): try ElevenLabs.WorkflowToolNestedToolsStepModelInput.coder.json(value)
                case .workflowToolMaxIterationsExceededStepModel(let value): try ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowToolResponseModelInput {
    public enum Steps: Hashable, Sendable, JSON.Coded {
        indirect case workflowToolEdgeStepModel(ElevenLabs.WorkflowToolEdgeStepModel)
        indirect case workflowToolNestedToolsStepModelInput(ElevenLabs.WorkflowToolNestedToolsStepModelInput)
        indirect case workflowToolMaxIterationsExceededStepModel(ElevenLabs.WorkflowToolMaxIterationsExceededStepModel)
        case other(JSON)
    }
}
