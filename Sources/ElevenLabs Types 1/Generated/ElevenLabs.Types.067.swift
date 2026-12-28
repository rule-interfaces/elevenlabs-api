public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentCallLimits: Hashable, Sendable, JSON.Coded {
        public var agentConcurrencyLimit: Int64?
        public var dailyLimit: Int64?
        public var burstingEnabled: Bool?

        public init(agentConcurrencyLimit: Int64? = nil, dailyLimit: Int64? = nil, burstingEnabled: Bool? = nil) {
            self.agentConcurrencyLimit = agentConcurrencyLimit
            self.dailyLimit = dailyLimit
            self.burstingEnabled = burstingEnabled
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateSpeechEngineRequest: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
