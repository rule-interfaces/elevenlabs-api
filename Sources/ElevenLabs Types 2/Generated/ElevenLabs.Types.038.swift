public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentVersionMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var agentId: String
        public var branchId: String
        public var versionDescription: String
        public var seqNoInBranch: Int64
        public var timeCommittedSecs: Int64
        public var parents: ElevenLabs.AgentVersionParents
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var mergedAuthors: [ElevenLabs.ResourceAccessInfo]?

        public init(
            id: String,
            agentId: String,
            branchId: String,
            versionDescription: String,
            seqNoInBranch: Int64,
            timeCommittedSecs: Int64,
            parents: ElevenLabs.AgentVersionParents,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            mergedAuthors: [ElevenLabs.ResourceAccessInfo]? = nil
        ) {
            self.id = id
            self.agentId = agentId
            self.branchId = branchId
            self.versionDescription = versionDescription
            self.seqNoInBranch = seqNoInBranch
            self.timeCommittedSecs = timeCommittedSecs
            self.parents = parents
            self.accessInfo = accessInfo
            self.mergedAuthors = mergedAuthors
        }
    }
}
