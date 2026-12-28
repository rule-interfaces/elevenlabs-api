public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceAccentResponseModel: Hashable, Sendable, JSON.Coded {
        public var accent: String
        public var language: String
        public var code: String
        public var name: String

        public init(accent: String, language: String, code: String, name: String) {
            self.accent = accent
            self.language = language
            self.code = code
            self.name = name
        }
    }
}
