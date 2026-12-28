import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTConditionalOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTConditionalOperatorNodeInput.TypeValue.conditionalOperator)
        public let type: ElevenLabs.ASTConditionalOperatorNodeInput.TypeValue
        public var condition: ElevenLabs.ASTNodeInput
        @Named("trueExpression")
        public var trueExpression: ElevenLabs.ASTNodeInput
        @Named("falseExpression")
        public var falseExpression: ElevenLabs.ASTNodeInput

        public init(condition: ElevenLabs.ASTNodeInput, trueExpression: ElevenLabs.ASTNodeInput, falseExpression: ElevenLabs.ASTNodeInput) {
            self.condition = condition
            self.trueExpression = trueExpression
            self.falseExpression = falseExpression
            self.type = .conditionalOperator
        }

        private init(
            type: ElevenLabs.ASTConditionalOperatorNodeInput.TypeValue,
            condition: ElevenLabs.ASTNodeInput,
            trueExpression: ElevenLabs.ASTNodeInput,
            falseExpression: ElevenLabs.ASTNodeInput
        ) {
            self.type = type
            self.condition = condition
            self.trueExpression = trueExpression
            self.falseExpression = falseExpression
        }
    }
}

extension ElevenLabs.ASTConditionalOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTConditionalOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionalOperator = "conditional_operator"
    }
}
