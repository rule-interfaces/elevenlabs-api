import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailLLMVerdict: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GuardrailLLMVerdict.TypeValue.llm)
        public let type: ElevenLabs.GuardrailLLMVerdict.TypeValue
        public var rationale: String

        public init(rationale: String) {
            self.rationale = rationale
            self.type = .llm
        }

        private init(type: ElevenLabs.GuardrailLLMVerdict.TypeValue, rationale: String) {
            self.type = type
            self.rationale = rationale
        }
    }
}

extension ElevenLabs.GuardrailLLMVerdict.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GuardrailLLMVerdict {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
