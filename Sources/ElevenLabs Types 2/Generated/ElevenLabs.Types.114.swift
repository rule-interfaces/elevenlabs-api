public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentQueueingConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var waitTimeoutSeconds: Int64?
        public var holdAudio: ElevenLabs.AgentHoldAudioConfig?

        public init(enabled: Bool? = nil, waitTimeoutSeconds: Int64? = nil, holdAudio: ElevenLabs.AgentHoldAudioConfig? = nil) {
            self.enabled = enabled
            self.waitTimeoutSeconds = waitTimeoutSeconds
            self.holdAudio = holdAudio
        }
    }
}
