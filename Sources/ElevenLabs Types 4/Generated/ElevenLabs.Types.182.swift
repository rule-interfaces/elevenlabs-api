import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTConditionalOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTConditionalOperatorNodeOutput.TypeValue
        public var condition: ElevenLabs.ASTNodeOutput
        @Named("trueExpression")
        public var trueExpression: ElevenLabs.ASTNodeOutput
        @Named("falseExpression")
        public var falseExpression: ElevenLabs.ASTNodeOutput

        public init(condition: ElevenLabs.ASTNodeOutput, trueExpression: ElevenLabs.ASTNodeOutput, falseExpression: ElevenLabs.ASTNodeOutput) {
            self.condition = condition
            self.trueExpression = trueExpression
            self.falseExpression = falseExpression
            self.type = .conditionalOperator
        }

        private init(
            type: ElevenLabs.ASTConditionalOperatorNodeOutput.TypeValue,
            condition: ElevenLabs.ASTNodeOutput,
            trueExpression: ElevenLabs.ASTNodeOutput,
            falseExpression: ElevenLabs.ASTNodeOutput
        ) {
            self.type = type
            self.condition = condition
            self.trueExpression = trueExpression
            self.falseExpression = falseExpression
        }
    }
}

extension ElevenLabs.ASTConditionalOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTConditionalOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionalOperator = "conditional_operator"
    }
}
