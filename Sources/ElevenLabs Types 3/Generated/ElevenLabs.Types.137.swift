import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIToolChoiceFunction: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenAIToolChoiceFunction.TypeValue.function)
        public let type: ElevenLabs.OpenAIToolChoiceFunction.TypeValue
        public var function: ElevenLabs.OpenAIToolChoiceFunctionInner

        public init(function: ElevenLabs.OpenAIToolChoiceFunctionInner) {
            self.function = function
            self.type = .function
        }

        private init(type: ElevenLabs.OpenAIToolChoiceFunction.TypeValue, function: ElevenLabs.OpenAIToolChoiceFunctionInner) {
            self.type = type
            self.function = function
        }
    }
}

extension ElevenLabs.OpenAIToolChoiceFunction.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenAIToolChoiceFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
