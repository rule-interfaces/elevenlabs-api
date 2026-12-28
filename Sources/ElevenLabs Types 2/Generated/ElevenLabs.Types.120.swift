public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDeploymentHistoryItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deployedAtUnixSecs: Int64
        public var isActive: Bool
        public var trafficPercentageBranchIdMap: [String: Double]?
        public var source: ElevenLabs.AgentDeploymentHistoryItem.Source?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?

        public init(
            id: String,
            deployedAtUnixSecs: Int64,
            isActive: Bool,
            trafficPercentageBranchIdMap: [String: Double]? = nil,
            source: ElevenLabs.AgentDeploymentHistoryItem.Source? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil
        ) {
            self.id = id
            self.deployedAtUnixSecs = deployedAtUnixSecs
            self.isActive = isActive
            self.trafficPercentageBranchIdMap = trafficPercentageBranchIdMap
            self.source = source
            self.accessInfo = accessInfo
        }
    }
}

extension ElevenLabs.AgentDeploymentHistoryItem.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "branch_merge": .branchMerge
            case "duplicate": .duplicate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .branchMerge: "branch_merge"
        case .duplicate: "duplicate"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentDeploymentHistoryItem {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case branchMerge
        case duplicate
        case other(String)
    }
}
