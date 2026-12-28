import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleLanguagesResponse: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SingleLanguagesResponse.Kind.single)
        public let kind: ElevenLabs.SingleLanguagesResponse.Kind
        public var languages: [ElevenLabs.LanguageInfo]

        public init(languages: [ElevenLabs.LanguageInfo]) {
            self.languages = languages
            self.kind = .single
        }

        private init(kind: ElevenLabs.SingleLanguagesResponse.Kind, languages: [ElevenLabs.LanguageInfo]) {
            self.kind = kind
            self.languages = languages
        }
    }
}

extension ElevenLabs.SingleLanguagesResponse.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.SingleLanguagesResponse {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case single
    }
}
