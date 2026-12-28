import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDialDigitsDynamicVariable: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Absent(ElevenLabs.PostDialDigitsDynamicVariable.TypeValue.dynamic)
        public let type: ElevenLabs.PostDialDigitsDynamicVariable.TypeValue

        public init(value: String) {
            self.value = value
            self.type = .dynamic
        }

        private init(value: String, type: ElevenLabs.PostDialDigitsDynamicVariable.TypeValue) {
            self.value = value
            self.type = type
        }
    }
}

extension ElevenLabs.PostDialDigitsDynamicVariable.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PostDialDigitsDynamicVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamic
    }
}
