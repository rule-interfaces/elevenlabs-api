import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTOrOperatorNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTOrOperatorNodeInput.TypeValue.orOperator)
        public let type: ElevenLabs.ASTOrOperatorNodeInput.TypeValue
        public var children: [ElevenLabs.ASTNodeInput]

        public init(children: [ElevenLabs.ASTNodeInput]) {
            self.children = children
            self.type = .orOperator
        }

        private init(type: ElevenLabs.ASTOrOperatorNodeInput.TypeValue, children: [ElevenLabs.ASTNodeInput]) {
            self.type = type
            self.children = children
        }
    }
}

extension ElevenLabs.ASTOrOperatorNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTOrOperatorNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orOperator = "or_operator"
    }
}
