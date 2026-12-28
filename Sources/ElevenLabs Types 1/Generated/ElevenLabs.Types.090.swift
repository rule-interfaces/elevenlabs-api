public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingMediaMetadata: Hashable, Sendable, JSON.Coded {
        public var contentType: String
        public var duration: Double

        public init(contentType: String, duration: Double) {
            self.contentType = contentType
            self.duration = duration
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LipsyncOutputs: Hashable, Sendable, JSON.Coded {
        public var syncedVideo: String?

        public init(syncedVideo: String? = nil) {
            self.syncedVideo = syncedVideo
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageResponseModel: Hashable, Sendable, JSON.Coded {
        public var languageId: String
        public var name: String

        public init(languageId: String, name: String) {
            self.languageId = languageId
            self.name = name
        }
    }
}
