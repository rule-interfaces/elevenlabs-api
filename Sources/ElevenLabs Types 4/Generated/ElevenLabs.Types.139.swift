import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTGreaterThanOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTGreaterThanOperatorNodeInput.TypeValue.gtOperator)
        public let type: ElevenLabs.ASTGreaterThanOperatorNodeInput.TypeValue
        public var left: ElevenLabs.ASTNodeInput
        public var right: ElevenLabs.ASTNodeInput

        public init(left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.left = left
            self.right = right
            self.type = .gtOperator
        }

        private init(type: ElevenLabs.ASTGreaterThanOperatorNodeInput.TypeValue, left: ElevenLabs.ASTNodeInput, right: ElevenLabs.ASTNodeInput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTGreaterThanOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTGreaterThanOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gtOperator = "gt_operator"
    }
}
