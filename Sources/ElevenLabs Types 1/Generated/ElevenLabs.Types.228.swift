public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryElevenAssistantCommonModel: Hashable, Sendable, JSON.Coded {
        public var isElevenAssistant: Bool?

        public init(isElevenAssistant: Bool? = nil) {
            self.isElevenAssistant = isElevenAssistant
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationVoiceRewardModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var rewardUsdCents: Double

        public init(voiceId: String, rewardUsdCents: Double) {
            self.voiceId = voiceId
            self.rewardUsdCents = rewardUsdCents
        }
    }
}
