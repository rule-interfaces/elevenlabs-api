public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTStringNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTStringNodeOutput.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .stringLiteral
        }

        private init(type: ElevenLabs.ASTStringNodeOutput.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.ASTStringNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTStringNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringLiteral = "string_literal"
    }
}
