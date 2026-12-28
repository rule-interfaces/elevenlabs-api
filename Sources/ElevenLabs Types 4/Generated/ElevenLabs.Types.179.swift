public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTSubtractionOperatorNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTSubtractionOperatorNodeOutput.TypeValue
        public var left: ElevenLabs.ASTNodeOutput
        public var right: ElevenLabs.ASTNodeOutput

        public init(left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.left = left
            self.right = right
            self.type = .subOperator
        }

        private init(type: ElevenLabs.ASTSubtractionOperatorNodeOutput.TypeValue, left: ElevenLabs.ASTNodeOutput, right: ElevenLabs.ASTNodeOutput) {
            self.type = type
            self.left = left
            self.right = right
        }
    }
}

extension ElevenLabs.ASTSubtractionOperatorNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTSubtractionOperatorNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subOperator = "sub_operator"
    }
}
