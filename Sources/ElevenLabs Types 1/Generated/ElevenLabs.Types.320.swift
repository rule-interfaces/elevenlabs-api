public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioSegment: Hashable, Sendable, JSON.Coded {
        public var startMs: Int64
        public var endMs: Int64
        public var description: String
        public var segmentType: String?
        public var hasSpeech: Bool?
        public var hasMusic: Bool?
        public var pacing: String?

        public init(startMs: Int64, endMs: Int64, description: String, segmentType: String? = nil, hasSpeech: Bool? = nil, hasMusic: Bool? = nil, pacing: String? = nil) {
            self.startMs = startMs
            self.endMs = endMs
            self.description = description
            self.segmentType = segmentType
            self.hasSpeech = hasSpeech
            self.hasMusic = hasMusic
            self.pacing = pacing
        }
    }
}
