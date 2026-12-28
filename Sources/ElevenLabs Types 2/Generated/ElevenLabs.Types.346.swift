import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolMaxIterationsExceededStepModel: Hashable, Sendable, JSON.Coded {
        public var stepLatencySecs: Double
        @Absent(ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.TypeValue.maxIterationsExceeded)
        public let type: ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.TypeValue
        public var maxIterations: Int64

        public init(stepLatencySecs: Double, maxIterations: Int64) {
            self.stepLatencySecs = stepLatencySecs
            self.maxIterations = maxIterations
            self.type = .maxIterationsExceeded
        }

        private init(stepLatencySecs: Double, type: ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.TypeValue, maxIterations: Int64) {
            self.stepLatencySecs = stepLatencySecs
            self.type = type
            self.maxIterations = maxIterations
        }
    }
}

extension ElevenLabs.WorkflowToolMaxIterationsExceededStepModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolMaxIterationsExceededStepModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxIterationsExceeded = "max_iterations_exceeded"
    }
}
