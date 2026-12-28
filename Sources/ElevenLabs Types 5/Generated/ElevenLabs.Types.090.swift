public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerSegment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var startTime: Double
        public var endTime: Double
        public var text: String
        public var subtitles: [ElevenLabs.SegmentSubtitleFrame]
        public var dubs: [String: ElevenLabs.DubbedSegment]

        public init(id: String, startTime: Double, endTime: Double, text: String, subtitles: [ElevenLabs.SegmentSubtitleFrame], dubs: [String: ElevenLabs.DubbedSegment]) {
            self.id = id
            self.startTime = startTime
            self.endTime = endTime
            self.text = text
            self.subtitles = subtitles
            self.dubs = dubs
        }
    }
}
