public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolResponseModelOutput: Hashable, Sendable, JSON.Coded {
        public var steps: [ElevenLabs.WorkflowToolResponseModelOutput.Steps]?

        public init(steps: [ElevenLabs.WorkflowToolResponseModelOutput.Steps]? = nil) {
            self.steps = steps
        }
    }
}

extension ElevenLabs.WorkflowToolResponseModelOutput.Steps {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("nested_tools") {
                    return .workflowToolNestedToolsStepModelOutput(try ElevenLabs.WorkflowToolNestedToolsStepModelOutput.coder.parse(json: json))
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
                case .workflowToolNestedToolsStepModelOutput(let value): try ElevenLabs.WorkflowToolNestedToolsStepModelOutput.coder.json(value)
                case .workflowToolMaxIterationsExceededStepModel(let value): try ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowToolResponseModelOutput {
    public enum Steps: Hashable, Sendable, JSON.Coded {
        indirect case workflowToolEdgeStepModel(ElevenLabs.WorkflowToolEdgeStepModel)
        indirect case workflowToolNestedToolsStepModelOutput(ElevenLabs.WorkflowToolNestedToolsStepModelOutput)
        indirect case workflowToolMaxIterationsExceededStepModel(ElevenLabs.WorkflowToolMaxIterationsExceededStepModel)
        case other(JSON)
    }
}
