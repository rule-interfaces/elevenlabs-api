public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomSIPHeaderWithDynamicVariable: Hashable, Sendable, JSON.Coded {
        public var value: String
        public let type: ElevenLabs.CustomSIPHeaderWithDynamicVariable.TypeValue
        public var key: String

        public init(value: String, key: String) {
            self.value = value
            self.key = key
            self.type = .dynamic
        }

        private init(value: String, type: ElevenLabs.CustomSIPHeaderWithDynamicVariable.TypeValue, key: String) {
            self.value = value
            self.type = type
            self.key = key
        }
    }
}

extension ElevenLabs.CustomSIPHeaderWithDynamicVariable.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.CustomSIPHeaderWithDynamicVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamic
    }
}
