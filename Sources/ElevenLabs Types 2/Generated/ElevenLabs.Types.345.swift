import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolEdgeStepModel: Hashable, Sendable, JSON.Coded {
        public var stepLatencySecs: Double
        @Absent(ElevenLabs.WorkflowToolEdgeStepModel.TypeValue.edge)
        public let type: ElevenLabs.WorkflowToolEdgeStepModel.TypeValue
        public var edgeId: String
        public var targetNodeId: String

        public init(stepLatencySecs: Double, edgeId: String, targetNodeId: String) {
            self.stepLatencySecs = stepLatencySecs
            self.edgeId = edgeId
            self.targetNodeId = targetNodeId
            self.type = .edge
        }

        private init(stepLatencySecs: Double, type: ElevenLabs.WorkflowToolEdgeStepModel.TypeValue, edgeId: String, targetNodeId: String) {
            self.stepLatencySecs = stepLatencySecs
            self.type = type
            self.edgeId = edgeId
            self.targetNodeId = targetNodeId
        }
    }
}

extension ElevenLabs.WorkflowToolEdgeStepModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolEdgeStepModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edge
    }
}
