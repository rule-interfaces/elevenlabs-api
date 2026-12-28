public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMessagesPersistedAgent: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.AgentMessagesPersistedAgent.TypeValue
        public var agentId: String
        public var branchId: String?
        public var overrides: ElevenLabs.AgentMessagesOverrides?

        public init(agentId: String, branchId: String? = nil, overrides: ElevenLabs.AgentMessagesOverrides? = nil) {
            self.agentId = agentId
            self.branchId = branchId
            self.overrides = overrides
            self.type = .persisted
        }

        private init(type: ElevenLabs.AgentMessagesPersistedAgent.TypeValue, agentId: String, branchId: String?, overrides: ElevenLabs.AgentMessagesOverrides?) {
            self.type = type
            self.agentId = agentId
            self.branchId = branchId
            self.overrides = overrides
        }
    }
}

extension ElevenLabs.AgentMessagesPersistedAgent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentMessagesPersistedAgent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case persisted
    }
}
