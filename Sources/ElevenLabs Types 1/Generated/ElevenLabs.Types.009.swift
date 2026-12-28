public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptRevisionResponse: Hashable, Sendable, JSON.Coded {
        public var revision: Int64

        public init(revision: Int64) {
            self.revision = revision
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingSegmentUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var speakerId: String?
        public var startS: Double?
        public var endS: Double?

        public init(text: String? = nil, speakerId: String? = nil, startS: Double? = nil, endS: Double? = nil) {
            self.text = text
            self.speakerId = speakerId
            self.startS = startS
            self.endS = endS
        }
    }
}
