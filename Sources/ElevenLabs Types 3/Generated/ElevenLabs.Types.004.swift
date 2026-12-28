public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastConversationMode: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.PodcastConversationMode.TypeValue
        public var conversation: ElevenLabs.PodcastConversationModeData

        public init(conversation: ElevenLabs.PodcastConversationModeData) {
            self.conversation = conversation
            self.type = .conversation
        }

        private init(type: ElevenLabs.PodcastConversationMode.TypeValue, conversation: ElevenLabs.PodcastConversationModeData) {
            self.type = type
            self.conversation = conversation
        }
    }
}

extension ElevenLabs.PodcastConversationMode.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PodcastConversationMode {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}
