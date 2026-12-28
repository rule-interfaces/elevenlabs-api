public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingSourceMediaInfo: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var durationS: Double?
        public var hasVideo: Bool?
        public var mimeType: String?

        public init(filename: String? = nil, durationS: Double? = nil, hasVideo: Bool? = nil, mimeType: String? = nil) {
            self.filename = filename
            self.durationS = durationS
            self.hasVideo = hasVideo
            self.mimeType = mimeType
        }
    }
}
