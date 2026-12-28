public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingSourceSegmentUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var segment: ElevenLabs.DubbingTranscriptSegment
        public var revision: Int64

        public init(segment: ElevenLabs.DubbingTranscriptSegment, revision: Int64) {
            self.segment = segment
            self.revision = revision
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingBulkSourceSegmentUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var segments: [ElevenLabs.DubbingTranscriptSegment]
        public var revision: Int64

        public init(segments: [ElevenLabs.DubbingTranscriptSegment], revision: Int64) {
            self.segments = segments
            self.revision = revision
        }
    }
}
