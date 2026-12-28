public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetLanguagePresetResponse: Hashable, Sendable, JSON.Coded {
        public var firstMessage: String?
        public var textContents: ElevenLabs.WidgetTextContents?
        public var termsText: String?
        public var termsHtml: String?
        public var termsKey: String?

        @inline(never)
        public init(firstMessage: String? = nil, textContents: ElevenLabs.WidgetTextContents? = nil, termsText: String? = nil, termsHtml: String? = nil, termsKey: String? = nil) {
            self.firstMessage = firstMessage
            self.textContents = textContents
            self.termsText = termsText
            self.termsHtml = termsHtml
            self.termsKey = termsKey
        }
    }
}
