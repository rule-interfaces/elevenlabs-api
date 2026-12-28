public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioRefChunk: Hashable, Sendable, JSON.Coded {
        public var songId: String
        public var range: ElevenLabs.TimeRange

        public init(songId: String, range: ElevenLabs.TimeRange) {
            self.songId = songId
            self.range = range
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WordTimestamp: Hashable, Sendable, JSON.Coded {
        public var word: String
        public var startMs: Int64
        public var endMs: Int64

        public init(word: String, startMs: Int64, endMs: Int64) {
            self.word = word
            self.startMs = startMs
            self.endMs = endMs
        }
    }
}
