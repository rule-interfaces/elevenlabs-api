public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VisitedAgentRef: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var branchId: String?

        public init(agentId: String, branchId: String? = nil) {
            self.agentId = agentId
            self.branchId = branchId
        }
    }
}
