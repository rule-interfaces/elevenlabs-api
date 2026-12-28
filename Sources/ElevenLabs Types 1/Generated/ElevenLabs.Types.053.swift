import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariableAssignment: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DynamicVariableAssignment.Source.response)
        public let source: ElevenLabs.DynamicVariableAssignment.Source
        public var dynamicVariable: String
        public var valuePath: String
        public var sanitize: Bool?
        public var preserveNativeType: Bool?

        public init(dynamicVariable: String, valuePath: String, sanitize: Bool? = nil, preserveNativeType: Bool? = nil) {
            self.dynamicVariable = dynamicVariable
            self.valuePath = valuePath
            self.sanitize = sanitize
            self.preserveNativeType = preserveNativeType
            self.source = .response
        }

        private init(source: ElevenLabs.DynamicVariableAssignment.Source, dynamicVariable: String, valuePath: String, sanitize: Bool?, preserveNativeType: Bool?) {
            self.source = source
            self.dynamicVariable = dynamicVariable
            self.valuePath = valuePath
            self.sanitize = sanitize
            self.preserveNativeType = preserveNativeType
        }
    }
}

extension ElevenLabs.DynamicVariableAssignment.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.DynamicVariableAssignment {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}
