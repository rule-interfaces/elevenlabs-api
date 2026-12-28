public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDeploymentResponse: Hashable, Sendable, JSON.Coded {
        public var trafficPercentageBranchIdMap: [String: Double]?

        public init(trafficPercentageBranchIdMap: [String: Double]? = nil) {
            self.trafficPercentageBranchIdMap = trafficPercentageBranchIdMap
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentMergeProposalResponseModel: Hashable, Sendable, JSON.Coded {
        public var createdMergeProposalId: String

        public init(createdMergeProposalId: String) {
            self.createdMergeProposalId = createdMergeProposalId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EraseUserMemoryResponseModel: Hashable, Sendable, JSON.Coded {
        public var erasedAtUnixSecs: Int64
        public var optedOut: Bool

        public init(erasedAtUnixSecs: Int64, optedOut: Bool) {
            self.erasedAtUnixSecs = erasedAtUnixSecs
            self.optedOut = optedOut
        }
    }
}
