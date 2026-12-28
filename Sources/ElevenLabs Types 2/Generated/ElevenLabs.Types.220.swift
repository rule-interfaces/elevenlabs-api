import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestWorkflowNodeTransitionEvaluationNodeId: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId.TypeValue.nodeId)
        public let type: ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId.TypeValue
        public var agentId: String
        public var targetNodeId: String

        public init(agentId: String, targetNodeId: String) {
            self.agentId = agentId
            self.targetNodeId = targetNodeId
            self.type = .nodeId
        }

        private init(type: ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId.TypeValue, agentId: String, targetNodeId: String) {
            self.type = type
            self.agentId = agentId
            self.targetNodeId = targetNodeId
        }
    }
}

extension ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nodeId = "node_id"
    }
}
