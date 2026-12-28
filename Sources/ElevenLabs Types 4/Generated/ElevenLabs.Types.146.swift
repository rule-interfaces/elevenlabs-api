import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTDivisionOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTDivisionOperatorNodeInput.TypeValue.divOperator)
        public let type: ElevenLabs.ASTDivisionOperatorNodeInput.TypeValue
        public var left: ElevenLabs.ASTNodeInput
        public var right: ElevenLabs.ASTNodeInput

        public init(left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.left = left
            self.right = right
            self.type = .divOperator
        }

        private init(type: ElevenLabs.ASTDivisionOperatorNodeInput.TypeValue, left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTDivisionOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTDivisionOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case divOperator = "div_operator"
    }
}
