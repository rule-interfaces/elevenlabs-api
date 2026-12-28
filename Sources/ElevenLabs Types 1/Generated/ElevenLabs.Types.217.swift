import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTNullNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTNullNodeInput.TypeValue.nullLiteral)
        public let type: ElevenLabs.ASTNullNodeInput.TypeValue

        public init() {
            self.type = .nullLiteral
        }

        private init(type: ElevenLabs.ASTNullNodeInput.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.ASTNullNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTNullNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nullLiteral = "null_literal"
    }
}
