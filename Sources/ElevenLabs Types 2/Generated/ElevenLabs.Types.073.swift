public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionPronunciationRule: Hashable, Sendable, JSON.Coded {
        public var word: String
        public var pronunciation: String

        public init(word: String, pronunciation: String) {
            self.word = word
            self.pronunciation = pronunciation
        }
    }
}
