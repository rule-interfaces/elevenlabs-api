public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationTTSUsageModel: Hashable, Sendable, JSON.Coded {
        public var primaryTtsModel: String?
        public var totalAudioOutputSeconds: Double?
        public var totalCharacters: Int64?
        public var perVoiceUsage: [ElevenLabs.ConversationVoiceUsageModel]?

        public init(primaryTtsModel: String? = nil, totalAudioOutputSeconds: Double? = nil, totalCharacters: Int64? = nil, perVoiceUsage: [ElevenLabs.ConversationVoiceUsageModel]? = nil) {
            self.primaryTtsModel = primaryTtsModel
            self.totalAudioOutputSeconds = totalAudioOutputSeconds
            self.totalCharacters = totalCharacters
            self.perVoiceUsage = perVoiceUsage
        }
    }
}
