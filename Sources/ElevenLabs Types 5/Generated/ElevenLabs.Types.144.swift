import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStateUpdateInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowStateUpdateInput.TypeValue.dynamicVariable)
        public let type: ElevenLabs.WorkflowStateUpdateInput.TypeValue
        public var variableName: String
        public var expression: ElevenLabs.ASTNodeInput
        public var required: Bool?

        public init(variableName: String, expression: ElevenLabs.ASTNodeInput, required: Bool? = nil) {
            self.variableName = variableName
            self.expression = expression
            self.required = required
            self.type = .dynamicVariable
        }

        private init(type: ElevenLabs.WorkflowStateUpdateInput.TypeValue, variableName: String, expression: ElevenLabs.ASTNodeInput, required: Bool?) {
            self.type = type
            self.variableName = variableName
            self.expression = expression
            self.required = required
        }
    }
}

extension ElevenLabs.WorkflowStateUpdateInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStateUpdateInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicVariable = "dynamic_variable"
    }
}
