public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTAndOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTAndOperatorNodeOutput.TypeValue
        public var children: [ElevenLabs.ASTNodeOutput]

        public init(children: [ElevenLabs.ASTNodeOutput]) {
            self.children = children
            self.type = .andOperator
        }

        private init(type: ElevenLabs.ASTAndOperatorNodeOutput.TypeValue, children: [ElevenLabs.ASTNodeOutput]) {
            self.type = type
            self.children = children
        }
    }
}

extension ElevenLabs.ASTAndOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTAndOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case andOperator = "and_operator"
    }
}
