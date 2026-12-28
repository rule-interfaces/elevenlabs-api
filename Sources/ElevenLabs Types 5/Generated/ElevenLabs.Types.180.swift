public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StateUpdateOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.StateUpdateOutput.TypeValue
        public var variableName: String
        public var expression: ElevenLabs.ASTNodeOutput
        public var required: Bool

        public init(variableName: String, expression: ElevenLabs.ASTNodeOutput, required: Bool) {
            self.variableName = variableName
            self.expression = expression
            self.required = required
            self.type = .dynamicVariable
        }

        private init(type: ElevenLabs.StateUpdateOutput.TypeValue, variableName: String, expression: ElevenLabs.ASTNodeOutput, required: Bool) {
            self.type = type
            self.variableName = variableName
            self.expression = expression
            self.required = required
        }
    }
}

extension ElevenLabs.StateUpdateOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.StateUpdateOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicVariable = "dynamic_variable"
    }
}
