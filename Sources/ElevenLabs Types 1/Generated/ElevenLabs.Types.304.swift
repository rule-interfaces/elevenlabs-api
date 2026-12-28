public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTNullNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTNullNodeOutput.TypeValue

        public init() {
            self.type = .nullLiteral
        }

        private init(type: ElevenLabs.ASTNullNodeOutput.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.ASTNullNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTNullNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nullLiteral = "null_literal"
    }
}
