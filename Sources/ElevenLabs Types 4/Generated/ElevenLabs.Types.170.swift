public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTOrOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTOrOperatorNodeOutput.TypeValue
        public var children: [ElevenLabs.ASTNodeOutput]

        public init(children: [ElevenLabs.ASTNodeOutput]) {
            self.children = children
            self.type = .orOperator
        }

        private init(type: ElevenLabs.ASTOrOperatorNodeOutput.TypeValue, children: [ElevenLabs.ASTNodeOutput]) {
            self.type = type
            self.children = children
        }
    }
}

extension ElevenLabs.ASTOrOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTOrOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orOperator = "or_operator"
    }
}
