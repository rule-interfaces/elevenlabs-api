public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetLanguagePreset: Hashable, Sendable, JSON.Coded {
        public var textContents: ElevenLabs.WidgetTextContents?
        public var textContentsTranslation: ElevenLabs.WidgetTextContentsTranslation?
        public var termsText: String?
        public var termsHtml: String?
        public var termsKey: String?
        public var termsTranslation: ElevenLabs.WidgetTermsTranslation?

        @inline(never)
        public init(
            textContents: ElevenLabs.WidgetTextContents? = nil,
            textContentsTranslation: ElevenLabs.WidgetTextContentsTranslation? = nil,
            termsText: String? = nil,
            termsHtml: String? = nil,
            termsKey: String? = nil,
            termsTranslation: ElevenLabs.WidgetTermsTranslation? = nil
        ) {
            self.textContents = textContents
            self.textContentsTranslation = textContentsTranslation
            self.termsText = termsText
            self.termsHtml = termsHtml
            self.termsKey = termsKey
            self.termsTranslation = termsTranslation
        }
    }
}
