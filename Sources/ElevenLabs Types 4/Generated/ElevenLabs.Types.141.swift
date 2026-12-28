import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTGreaterThanOrEqualsOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.TypeValue.gteOperator)
        public let type: ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.TypeValue
        public var left: ElevenLabs.ASTNodeInput
        public var right: ElevenLabs.ASTNodeInput

        public init(left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.left = left
            self.right = right
            self.type = .gteOperator
        }

        private init(type: ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.TypeValue, left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTGreaterThanOrEqualsOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gteOperator = "gte_operator"
    }
}
