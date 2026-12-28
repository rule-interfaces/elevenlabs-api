public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberAgentInfo: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var agentName: String
        public var environment: String?
        public var branchId: String?

        public init(agentId: String, agentName: String, environment: String? = nil, branchId: String? = nil) {
            self.agentId = agentId
            self.agentName = agentName
            self.environment = environment
            self.branchId = branchId
        }
    }
}
