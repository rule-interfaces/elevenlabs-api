public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExpressionConditionModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowExpressionConditionModelOutput.TypeValue
        public var expression: ElevenLabs.ASTNodeOutput
        public var label: String?

        public init(expression: ElevenLabs.ASTNodeOutput, label: String? = nil) {
            self.expression = expression
            self.label = label
            self.type = .expression
        }

        private init(type: ElevenLabs.WorkflowExpressionConditionModelOutput.TypeValue, expression: ElevenLabs.ASTNodeOutput, label: String?) {
            self.type = type
            self.expression = expression
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowExpressionConditionModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowExpressionConditionModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case expression
    }
}
