public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentLinkResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var token: ElevenLabs.ConversationTokenResponseModel?

        public init(agentId: String, token: ElevenLabs.ConversationTokenResponseModel? = nil) {
            self.agentId = agentId
            self.token = token
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAgentHoldAudioResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var holdAudio: ElevenLabs.AgentHoldAudioConfig

        public init(agentId: String, holdAudio: ElevenLabs.AgentHoldAudioConfig) {
            self.agentId = agentId
            self.holdAudio = holdAudio
        }
    }
}
