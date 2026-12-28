public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptInjectionGuardrail: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?

        public init(isEnabled: Bool? = nil) {
            self.isEnabled = isEnabled
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticVoiceGuardrail: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?

        public init(isEnabled: Bool? = nil) {
            self.isEnabled = isEnabled
        }
    }
}
