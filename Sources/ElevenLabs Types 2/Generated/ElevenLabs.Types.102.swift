public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryPhonemeRuleResponseModel: Hashable, Sendable, JSON.Coded {
        public var stringToReplace: String
        public let type: ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.TypeValue
        public var phoneme: String
        public var alphabet: String
        public var caseSensitive: Bool?
        public var wordBoundaries: Bool?

        public init(stringToReplace: String, phoneme: String, alphabet: String, caseSensitive: Bool? = nil, wordBoundaries: Bool? = nil) {
            self.stringToReplace = stringToReplace
            self.phoneme = phoneme
            self.alphabet = alphabet
            self.caseSensitive = caseSensitive
            self.wordBoundaries = wordBoundaries
            self.type = .phoneme
        }

        private init(
            stringToReplace: String,
            type: ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.TypeValue,
            phoneme: String,
            alphabet: String,
            caseSensitive: Bool?,
            wordBoundaries: Bool?
        ) {
            self.stringToReplace = stringToReplace
            self.type = type
            self.phoneme = phoneme
            self.alphabet = alphabet
            self.caseSensitive = caseSensitive
            self.wordBoundaries = wordBoundaries
        }
    }
}

extension ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PronunciationDictionaryPhonemeRuleResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneme
    }
}
