public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingMediaReference: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var contentType: String
        public var bucketName: String
        public var randomPathSlug: String
        public var durationSecs: Double
        public var isAudio: Bool
        public var url: String

        public init(src: String, contentType: String, bucketName: String, randomPathSlug: String, durationSecs: Double, isAudio: Bool, url: String) {
            self.src = src
            self.contentType = contentType
            self.bucketName = bucketName
            self.randomPathSlug = randomPathSlug
            self.durationSecs = durationSecs
            self.isAudio = isAudio
            self.url = url
        }
    }
}
