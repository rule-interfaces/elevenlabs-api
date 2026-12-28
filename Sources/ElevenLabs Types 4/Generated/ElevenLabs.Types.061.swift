import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBranchSummary: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var agentId: String
        public var description: String
        public var createdAt: Int64
        public var lastCommittedAt: Int64
        public var isArchived: Bool
        public var protectionStatus: ElevenLabs.AgentBranchSummary.ProtectionStatus?
        public var autoRebase: Bool?
        public var syncStatus: ElevenLabs.BranchSyncStatus?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var currentLivePercentage: Double?
        public var parentBranchId: String?
        public var baseBranchId: String?
        public var draftExists: Bool?
        public var draftCreatedAt: Int64?
        public var draftIsBehindTip: Bool?
        @Named("calls_7d")
        public var calls7D: Int64?
        public var commitsAhead: Int64?
        public var commitsBehind: Int64?
        public var mergedIntoBranchId: String?

        public init(
            id: String,
            name: String,
            agentId: String,
            description: String,
            createdAt: Int64,
            lastCommittedAt: Int64,
            isArchived: Bool,
            protectionStatus: ElevenLabs.AgentBranchSummary.ProtectionStatus? = nil,
            autoRebase: Bool? = nil,
            syncStatus: ElevenLabs.BranchSyncStatus? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            currentLivePercentage: Double? = nil,
            parentBranchId: String? = nil,
            baseBranchId: String? = nil,
            draftExists: Bool? = nil,
            draftCreatedAt: Int64? = nil,
            draftIsBehindTip: Bool? = nil,
            calls7D: Int64? = nil,
            commitsAhead: Int64? = nil,
            commitsBehind: Int64? = nil,
            mergedIntoBranchId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.agentId = agentId
            self.description = description
            self.createdAt = createdAt
            self.lastCommittedAt = lastCommittedAt
            self.isArchived = isArchived
            self.protectionStatus = protectionStatus
            self.autoRebase = autoRebase
            self.syncStatus = syncStatus
            self.accessInfo = accessInfo
            self.currentLivePercentage = currentLivePercentage
            self.parentBranchId = parentBranchId
            self.baseBranchId = baseBranchId
            self.draftExists = draftExists
            self.draftCreatedAt = draftCreatedAt
            self.draftIsBehindTip = draftIsBehindTip
            self.calls7D = calls7D
            self.commitsAhead = commitsAhead
            self.commitsBehind = commitsBehind
            self.mergedIntoBranchId = mergedIntoBranchId
        }
    }
}

extension ElevenLabs.AgentBranchSummary.ProtectionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "writer_perms_required": .writerPermsRequired
            case "admin_perms_required": .adminPermsRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .writerPermsRequired: "writer_perms_required"
        case .adminPermsRequired: "admin_perms_required"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentBranchSummary {
    public enum ProtectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case writerPermsRequired
        case adminPermsRequired
        case other(String)
    }
}
