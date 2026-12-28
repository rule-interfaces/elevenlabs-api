import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PairedLanguagesResponse: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PairedLanguagesResponse.Kind.pair)
        public let kind: ElevenLabs.PairedLanguagesResponse.Kind
        public var languagePairs: [ElevenLabs.LanguagePairInfo]

        public init(languagePairs: [ElevenLabs.LanguagePairInfo]) {
            self.languagePairs = languagePairs
            self.kind = .pair
        }

        private init(kind: ElevenLabs.PairedLanguagesResponse.Kind, languagePairs: [ElevenLabs.LanguagePairInfo]) {
            self.kind = kind
            self.languagePairs = languagePairs
        }
    }
}

extension ElevenLabs.PairedLanguagesResponse.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.PairedLanguagesResponse {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pair
    }
}
