import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTAndOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTAndOperatorNodeInput.TypeValue.andOperator)
        public let type: ElevenLabs.ASTAndOperatorNodeInput.TypeValue
        public var children: [ElevenLabs.ASTNodeInput]

        public init(children: [ElevenLabs.ASTNodeInput]) {
            self.children = children
            self.type = .andOperator
        }

        private init(type: ElevenLabs.ASTAndOperatorNodeInput.TypeValue, children: [ElevenLabs.ASTNodeInput]) {
            self.type = type
            self.children = children
        }
    }
}

extension ElevenLabs.ASTAndOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTAndOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case andOperator = "and_operator"
    }
}
