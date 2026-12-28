public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguagePresetInput: Hashable, Sendable, JSON.Coded {
        public var overrides: ElevenLabs.ConversationConfigClientOverrideInput
        public var firstMessageTranslation: ElevenLabs.LanguagePresetTranslation?
        public var softTimeoutTranslation: ElevenLabs.LanguagePresetTranslation?
        public var noisyEnvironmentMessageTranslation: ElevenLabs.LanguagePresetTranslation?

        public init(
            overrides: ElevenLabs.ConversationConfigClientOverrideInput,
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
