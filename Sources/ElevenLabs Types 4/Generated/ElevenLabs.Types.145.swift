import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTMultiplicationOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTMultiplicationOperatorNodeInput.TypeValue.mulOperator)
        public let type: ElevenLabs.ASTMultiplicationOperatorNodeInput.TypeValue
        public var left: ElevenLabs.ASTNodeInput
        public var right: ElevenLabs.ASTNodeInput

        public init(left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.left = left
            self.right = right
            self.type = .mulOperator
        }

        private init(type: ElevenLabs.ASTMultiplicationOperatorNodeInput.TypeValue, left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTMultiplicationOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTMultiplicationOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mulOperator = "mul_operator"
    }
}
