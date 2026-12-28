public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbedSegment: Hashable, Sendable, JSON.Coded {
        public var startTime: Double
        public var endTime: Double
        public var subtitles: [ElevenLabs.SegmentSubtitleFrame]
        public var audioStale: Bool
        public var text: String?
        public var mediaRef: ElevenLabs.DubbingMediaReference?

        public init(startTime: Double, endTime: Double, subtitles: [ElevenLabs.SegmentSubtitleFrame], audioStale: Bool, text: String? = nil, mediaRef: ElevenLabs.DubbingMediaReference? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.subtitles = subtitles
            self.audioStale = audioStale
            self.text = text
            self.mediaRef = mediaRef
        }
    }
}
