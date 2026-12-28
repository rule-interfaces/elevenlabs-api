import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariableSchemaOverride: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DynamicVariableSchemaOverride.Source.dynamicVariable)
        public let source: ElevenLabs.DynamicVariableSchemaOverride.Source
        public var dynamicVariable: String

        public init(dynamicVariable: String) {
            self.dynamicVariable = dynamicVariable
            self.source = .dynamicVariable
        }

        private init(source: ElevenLabs.DynamicVariableSchemaOverride.Source, dynamicVariable: String) {
            self.source = source
            self.dynamicVariable = dynamicVariable
        }
    }
}

extension ElevenLabs.DynamicVariableSchemaOverride.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.DynamicVariableSchemaOverride {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicVariable = "dynamic_variable"
    }
}
