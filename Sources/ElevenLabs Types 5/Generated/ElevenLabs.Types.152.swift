import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailsV1Output: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GuardrailsV1Output.Version._1)
        public let version: ElevenLabs.GuardrailsV1Output.Version
        public var focus: ElevenLabs.FocusGuardrail?
        public var promptInjection: ElevenLabs.PromptInjectionGuardrail?
        public var syntheticVoice: ElevenLabs.SyntheticVoiceGuardrail?
        public var humanVoice: ElevenLabs.HumanVoiceGuardrail?
        public var content: ElevenLabs.ContentGuardrailOutput?
        public var moderation: ElevenLabs.ModerationGuardrailOutput?
        public var custom: ElevenLabs.CustomGuardrailOutput?

        public init(
            focus: ElevenLabs.FocusGuardrail? = nil,
            promptInjection: ElevenLabs.PromptInjectionGuardrail? = nil,
            syntheticVoice: ElevenLabs.SyntheticVoiceGuardrail? = nil,
            humanVoice: ElevenLabs.HumanVoiceGuardrail? = nil,
            content: ElevenLabs.ContentGuardrailOutput? = nil,
            moderation: ElevenLabs.ModerationGuardrailOutput? = nil,
            custom: ElevenLabs.CustomGuardrailOutput? = nil
        ) {
            self.focus = focus
            self.promptInjection = promptInjection
            self.syntheticVoice = syntheticVoice
            self.humanVoice = humanVoice
            self.content = content
            self.moderation = moderation
            self.custom = custom
            self.version = ._1
        }

        private init(
            version: ElevenLabs.GuardrailsV1Output.Version,
            focus: ElevenLabs.FocusGuardrail?,
            promptInjection: ElevenLabs.PromptInjectionGuardrail?,
            syntheticVoice: ElevenLabs.SyntheticVoiceGuardrail?,
            humanVoice: ElevenLabs.HumanVoiceGuardrail?,
            content: ElevenLabs.ContentGuardrailOutput?,
            moderation: ElevenLabs.ModerationGuardrailOutput?,
            custom: ElevenLabs.CustomGuardrailOutput?
        ) {
            self.version = version
            self.focus = focus
            self.promptInjection = promptInjection
            self.syntheticVoice = syntheticVoice
            self.humanVoice = humanVoice
            self.content = content
            self.moderation = moderation
            self.custom = custom
        }
    }
}

extension ElevenLabs.GuardrailsV1Output.Version {
    public var description: String { rawValue }
}

extension ElevenLabs.GuardrailsV1Output {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _1 = "1"
    }
}
