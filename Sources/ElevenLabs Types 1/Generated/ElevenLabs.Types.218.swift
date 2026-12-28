import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTDynamicVariableNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTDynamicVariableNodeInput.TypeValue.dynamicVariable)
        public let type: ElevenLabs.ASTDynamicVariableNodeInput.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .dynamicVariable
        }

        private init(type: ElevenLabs.ASTDynamicVariableNodeInput.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension ElevenLabs.ASTDynamicVariableNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTDynamicVariableNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicVariable = "dynamic_variable"
    }
}
