public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryAliasRuleResponseModel: Hashable, Sendable, JSON.Coded {
        public var stringToReplace: String
        public let type: ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.TypeValue
        public var alias: String
        public var caseSensitive: Bool?
        public var wordBoundaries: Bool?

        public init(stringToReplace: String, alias: String, caseSensitive: Bool? = nil, wordBoundaries: Bool? = nil) {
            self.stringToReplace = stringToReplace
            self.alias = alias
            self.caseSensitive = caseSensitive
            self.wordBoundaries = wordBoundaries
            self.type = .alias
        }

        private init(stringToReplace: String, type: ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.TypeValue, alias: String, caseSensitive: Bool?, wordBoundaries: Bool?) {
            self.stringToReplace = stringToReplace
            self.type = type
            self.alias = alias
            self.caseSensitive = caseSensitive
            self.wordBoundaries = wordBoundaries
        }
    }
}

extension ElevenLabs.PronunciationDictionaryAliasRuleResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PronunciationDictionaryAliasRuleResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alias
    }
}
