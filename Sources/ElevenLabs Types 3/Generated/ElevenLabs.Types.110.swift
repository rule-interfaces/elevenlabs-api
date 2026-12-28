public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerReceptionistUsage: Hashable, Sendable, JSON.Coded {
        public var channels: [ElevenLabs.ResellerChannelUsage]
        public var llmTokens: [ElevenLabs.ResellerLLMTokenUsage]
        public var agentId: String?

        public init(channels: [ElevenLabs.ResellerChannelUsage], llmTokens: [ElevenLabs.ResellerLLMTokenUsage], agentId: String? = nil) {
            self.channels = channels
            self.llmTokens = llmTokens
            self.agentId = agentId
        }
    }
}
