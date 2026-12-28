public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptSegment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String
        public var speakerId: String
        public var startS: Double
        public var endS: Double
        public var externalId: String?

        public init(id: String, text: String, speakerId: String, startS: Double, endS: Double, externalId: String? = nil) {
            self.id = id
            self.text = text
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
            self.externalId = externalId
        }
    }
}
