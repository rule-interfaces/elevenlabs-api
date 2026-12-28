public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTargetTranscriptSegment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var speakerId: String
        public var startS: Double
        public var endS: Double
        public var sourceText: String
        public var translation: String?

        public init(id: String, speakerId: String, startS: Double, endS: Double, sourceText: String, translation: String? = nil) {
            self.id = id
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
            self.sourceText = sourceText
            self.translation = translation
        }
    }
}
