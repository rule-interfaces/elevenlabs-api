public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentBranchInfo: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var agentName: String
        public var branchId: String
        public var branchName: String
        public var isMain: Bool

        public init(agentId: String, agentName: String, branchId: String, branchName: String, isMain: Bool) {
            self.agentId = agentId
            self.agentName = agentName
            self.branchId = branchId
            self.branchName = branchName
            self.isMain = isMain
        }
    }
}
