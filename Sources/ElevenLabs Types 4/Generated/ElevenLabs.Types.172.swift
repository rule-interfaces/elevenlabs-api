public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTEqualsOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTEqualsOperatorNodeOutput.TypeValue
        public var left: ElevenLabs.ASTNodeOutput
        public var right: ElevenLabs.ASTNodeOutput

        public init(left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.left = left
            self.right = right
            self.type = .eqOperator
        }

        private init(type: ElevenLabs.ASTEqualsOperatorNodeOutput.TypeValue, left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTEqualsOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTEqualsOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eqOperator = "eq_operator"
    }
}
