public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialogueInput: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var voiceId: String

        public init(text: String, voiceId: String) {
            self.text = text
            self.voiceId = voiceId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastTextSource: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.PodcastTextSource.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: ElevenLabs.PodcastTextSource.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension ElevenLabs.PodcastTextSource.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PodcastTextSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
