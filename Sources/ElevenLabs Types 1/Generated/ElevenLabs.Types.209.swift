public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMetadata: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var branchId: String?
        public var workflowNodeId: String?
        public var versionId: String?

        public init(agentId: String, branchId: String? = nil, workflowNodeId: String? = nil, versionId: String? = nil) {
            self.agentId = agentId
            self.branchId = branchId
            self.workflowNodeId = workflowNodeId
            self.versionId = versionId
        }
    }
}
