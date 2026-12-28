public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationVoiceUsageModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var audioOutputSeconds: Double?

        public init(voiceId: String, audioOutputSeconds: Double? = nil) {
            self.voiceId = voiceId
            self.audioOutputSeconds = audioOutputSeconds
        }
    }
}
