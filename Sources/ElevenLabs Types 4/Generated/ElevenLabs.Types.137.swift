import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTEqualsOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTEqualsOperatorNodeInput.TypeValue.eqOperator)
        public let type: ElevenLabs.ASTEqualsOperatorNodeInput.TypeValue
        public var left: ElevenLabs.ASTNodeInput
        public var right: ElevenLabs.ASTNodeInput

        public init(left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.left = left
            self.right = right
            self.type = .eqOperator
        }

        private init(type: ElevenLabs.ASTEqualsOperatorNodeInput.TypeValue, left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTEqualsOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTEqualsOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eqOperator = "eq_operator"
    }
}
