public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastURLSource: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.PodcastURLSource.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: ElevenLabs.PodcastURLSource.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension ElevenLabs.PodcastURLSource.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PodcastURLSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertChapterResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}
