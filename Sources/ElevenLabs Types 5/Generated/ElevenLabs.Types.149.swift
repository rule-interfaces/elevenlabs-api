public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguagePresetOutput: Hashable, Sendable, JSON.Coded {
        public var overrides: ElevenLabs.ConversationConfigClientOverrideOutput
        public var firstMessageTranslation: ElevenLabs.LanguagePresetTranslation?
        public var softTimeoutTranslation: ElevenLabs.LanguagePresetTranslation?
        public var noisyEnvironmentMessageTranslation: ElevenLabs.LanguagePresetTranslation?

        public init(
            overrides: ElevenLabs.ConversationConfigClientOverrideOutput,
            firstMessageTranslation: ElevenLabs.LanguagePresetTranslation? = nil,
            softTimeoutTranslation: ElevenLabs.LanguagePresetTranslation? = nil,
            noisyEnvironmentMessageTranslation: ElevenLabs.LanguagePresetTranslation? = nil
        ) {
            self.overrides = overrides
            self.firstMessageTranslation = firstMessageTranslation
            self.softTimeoutTranslation = softTimeoutTranslation
            self.noisyEnvironmentMessageTranslation = noisyEnvironmentMessageTranslation
        }
    }
}
