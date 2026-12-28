public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastConversationModeData: Hashable, Sendable, JSON.Coded {
        public var hostVoiceId: String
        public var guestVoiceId: String

        public init(hostVoiceId: String, guestVoiceId: String) {
            self.hostVoiceId = hostVoiceId
            self.guestVoiceId = guestVoiceId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastBulletinModeData: Hashable, Sendable, JSON.Coded {
        public var hostVoiceId: String

        public init(hostVoiceId: String) {
            self.hostVoiceId = hostVoiceId
        }
    }
}
