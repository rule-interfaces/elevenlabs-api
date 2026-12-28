public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTDynamicVariableNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTDynamicVariableNodeOutput.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .dynamicVariable
        }

        private init(type: ElevenLabs.ASTDynamicVariableNodeOutput.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension ElevenLabs.ASTDynamicVariableNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTDynamicVariableNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicVariable = "dynamic_variable"
    }
}
