import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTStringNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTStringNodeInput.TypeValue.stringLiteral)
        public let type: ElevenLabs.ASTStringNodeInput.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .stringLiteral
        }

        private init(type: ElevenLabs.ASTStringNodeInput.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.ASTStringNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTStringNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringLiteral = "string_literal"
    }
}
