public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTLessThanOrEqualsOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.TypeValue
        public var left: ElevenLabs.ASTNodeOutput
        public var right: ElevenLabs.ASTNodeOutput

        public init(left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.left = left
            self.right = right
            self.type = .lteOperator
        }

        private init(type: ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.TypeValue, left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTLessThanOrEqualsOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lteOperator = "lte_operator"
    }
}
