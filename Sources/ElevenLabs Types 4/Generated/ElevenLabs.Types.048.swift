public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentResponseModel: Hashable, Sendable, JSON.Coded {
        public var blocks: [ElevenLabs.ChapterContentBlockResponseModel]

        public init(blocks: [ElevenLabs.ChapterContentBlockResponseModel]) {
            self.blocks = blocks
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptUtterance: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var speakerId: String?
        public var startS: Double?
        public var endS: Double?
        public var words: [ElevenLabs.DubbingTranscriptWord]?

        public init(text: String? = nil, speakerId: String? = nil, startS: Double? = nil, endS: Double? = nil, words: [ElevenLabs.DubbingTranscriptWord]? = nil) {
            self.text = text
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
            self.words = words
        }
    }
}
