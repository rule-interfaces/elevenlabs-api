public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestToolCallEvaluationModelOutput: Hashable, Sendable, JSON.Coded {
        public var parameters: [ElevenLabs.UnitTestToolCallParameter]?
        public var referencedTool: ElevenLabs.ReferencedToolCommonModel?
        public var verifyAbsence: Bool?
        public var workflowNodeTransition: ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId?
        public var guardrailTrigger: ElevenLabs.UnitTestGuardrailTriggerEvaluationModel?

        public init(
            parameters: [ElevenLabs.UnitTestToolCallParameter]? = nil,
            referencedTool: ElevenLabs.ReferencedToolCommonModel? = nil,
            verifyAbsence: Bool? = nil,
            workflowNodeTransition: ElevenLabs.UnitTestWorkflowNodeTransitionEvaluationNodeId? = nil,
            guardrailTrigger: ElevenLabs.UnitTestGuardrailTriggerEvaluationModel? = nil
        ) {
            self.parameters = parameters
            self.referencedTool = referencedTool
            self.verifyAbsence = verifyAbsence
            self.workflowNodeTransition = workflowNodeTransition
            self.guardrailTrigger = guardrailTrigger
        }
    }
}
