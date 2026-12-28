public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingBulkTargetSegmentUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var segments: [ElevenLabs.DubbingTargetTranscriptSegment]
        public var revision: Int64

        public init(segments: [ElevenLabs.DubbingTargetTranscriptSegment], revision: Int64) {
            self.segments = segments
            self.revision = revision
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTargetTranscriptResponse: Hashable, Sendable, JSON.Coded {
        public var targetLanguage: String
        public var segments: [ElevenLabs.DubbingTargetTranscriptSegment]
        public var revision: Int64
        public var sourceLanguage: String?

        public init(targetLanguage: String, segments: [ElevenLabs.DubbingTargetTranscriptSegment], revision: Int64, sourceLanguage: String? = nil) {
            self.targetLanguage = targetLanguage
            self.segments = segments
            self.revision = revision
            self.sourceLanguage = sourceLanguage
        }
    }
}
