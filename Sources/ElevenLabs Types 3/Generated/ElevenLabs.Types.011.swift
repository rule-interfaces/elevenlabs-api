public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingSourceTranscriptResponse: Hashable, Sendable, JSON.Coded {
        public var segments: [ElevenLabs.DubbingTranscriptSegment]
        public var revision: Int64
        public var language: String?

        public init(segments: [ElevenLabs.DubbingTranscriptSegment], revision: Int64, language: String? = nil) {
            self.segments = segments
            self.revision = revision
            self.language = language
        }
    }
}
