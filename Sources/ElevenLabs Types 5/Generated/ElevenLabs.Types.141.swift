import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExpressionConditionModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowExpressionConditionModelInput.TypeValue.expression)
        public let type: ElevenLabs.WorkflowExpressionConditionModelInput.TypeValue
        public var expression: ElevenLabs.ASTNodeInput
        public var label: String?

        public init(expression: ElevenLabs.ASTNodeInput, label: String? = nil) {
            self.expression = expression
            self.label = label
            self.type = .expression
        }

        private init(type: ElevenLabs.WorkflowExpressionConditionModelInput.TypeValue, expression: ElevenLabs.ASTNodeInput, label: String?) {
            self.type = type
            self.expression = expression
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowExpressionConditionModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowExpressionConditionModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case expression
    }
}
