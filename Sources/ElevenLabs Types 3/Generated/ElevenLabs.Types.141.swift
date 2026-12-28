public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguagePairInfo: Hashable, Sendable, JSON.Coded {
        public var sourceLanguage: ElevenLabs.LanguageInfo
        public var destinationLanguages: [ElevenLabs.LanguageInfo]

        public init(sourceLanguage: ElevenLabs.LanguageInfo, destinationLanguages: [ElevenLabs.LanguageInfo]) {
            self.sourceLanguage = sourceLanguage
            self.destinationLanguages = destinationLanguages
        }
    }
}
