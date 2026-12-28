public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTBooleanNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTBooleanNodeOutput.TypeValue
        public var value: Bool

        public init(value: Bool) {
            self.value = value
            self.type = .booleanLiteral
        }

        private init(type: ElevenLabs.ASTBooleanNodeOutput.TypeValue, value: Bool) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.ASTBooleanNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTBooleanNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case booleanLiteral = "boolean_literal"
    }
}
