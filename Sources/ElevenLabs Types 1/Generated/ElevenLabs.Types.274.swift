public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetTranscriptionData: Hashable, Sendable, JSON.Coded {
        public var languageCode: String
        public var text: String
        public var words: [String]
        public var wordStartTimesMs: [Int64]
        public var wordEndTimesMs: [Int64]
        public var wordSpeakerIds: [String?]

        public init(languageCode: String, text: String, words: [String], wordStartTimesMs: [Int64], wordEndTimesMs: [Int64], wordSpeakerIds: [String?]) {
            self.languageCode = languageCode
            self.text = text
            self.words = words
            self.wordStartTimesMs = wordStartTimesMs
            self.wordEndTimesMs = wordEndTimesMs
            self.wordSpeakerIds = wordSpeakerIds
        }
    }
}
