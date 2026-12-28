import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTBooleanNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTBooleanNodeInput.TypeValue.booleanLiteral)
        public let type: ElevenLabs.ASTBooleanNodeInput.TypeValue
        public var value: Bool

        public init(value: Bool) {
            self.value = value
            self.type = .booleanLiteral
        }

        private init(type: ElevenLabs.ASTBooleanNodeInput.TypeValue, value: Bool) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.ASTBooleanNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTBooleanNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case booleanLiteral = "boolean_literal"
    }
}
