public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiedVoiceLanguageResponseModel: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var modelId: String
        public var accent: String?
        public var locale: String?
        public var previewUrl: String?

        public init(language: String, modelId: String, accent: String? = nil, locale: String? = nil, previewUrl: String? = nil) {
            self.language = language
            self.modelId = modelId
            self.accent = accent
            self.locale = locale
            self.previewUrl = previewUrl
        }
    }
}
