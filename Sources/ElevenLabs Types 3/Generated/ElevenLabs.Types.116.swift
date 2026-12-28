public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptWord: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var wordType: String?
        public var startS: Double?
        public var endS: Double?
        public var characters: [ElevenLabs.DubbingTranscriptCharacter]?

        public init(text: String? = nil, wordType: String? = nil, startS: Double? = nil, endS: Double? = nil, characters: [ElevenLabs.DubbingTranscriptCharacter]? = nil) {
            self.text = text
            self.wordType = wordType
            self.startS = startS
            self.endS = endS
            self.characters = characters
        }
    }
}
