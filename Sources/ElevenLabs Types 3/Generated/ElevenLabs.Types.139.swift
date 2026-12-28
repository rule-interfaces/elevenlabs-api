public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SectionSource: Hashable, Sendable, JSON.Coded {
        public var songId: String
        public var range: ElevenLabs.TimeRange
        public var negativeRanges: [ElevenLabs.TimeRange]?

        public init(songId: String, range: ElevenLabs.TimeRange, negativeRanges: [ElevenLabs.TimeRange]? = nil) {
            self.songId = songId
            self.range = range
            self.negativeRanges = negativeRanges
        }
    }
}
