public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingLanguageOutputs: Hashable, Sendable, JSON.Coded {
        public var losslessAudio: String?
        public var subtitles: String?

        public init(losslessAudio: String? = nil, subtitles: String? = nil) {
            self.losslessAudio = losslessAudio
            self.subtitles = subtitles
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var retryable: Bool

        public init(code: String, message: String, retryable: Bool) {
            self.code = code
            self.message = message
            self.retryable = retryable
        }
    }
}
