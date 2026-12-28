public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHoldAudioConfig: Hashable, Sendable, JSON.Coded {
        public var audioPath: String
        public var audioUrl: String
        public var originalFilename: String
        public var durationSecs: Double
        public var sizeBytes: Int64

        public init(audioPath: String, audioUrl: String, originalFilename: String, durationSecs: Double, sizeBytes: Int64) {
            self.audioPath = audioPath
            self.audioUrl = audioUrl
            self.originalFilename = originalFilename
            self.durationSecs = durationSecs
            self.sizeBytes = sizeBytes
        }
    }
}
