public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBranchResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var agentId: String
        public var description: String
        public var createdAt: Int64
        public var lastCommittedAt: Int64
        public var isArchived: Bool
        public var protectionStatus: ElevenLabs.AgentBranchResponse.ProtectionStatus?
        public var autoRebase: Bool?
        public var syncStatus: ElevenLabs.BranchSyncStatus?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var currentLivePercentage: Double?
        public var parentBranch: ElevenLabs.AgentBranchBasicInfo?
        public var mostRecentVersions: [ElevenLabs.AgentVersionMetadata]?

        public init(
            id: String,
            name: String,
            agentId: String,
            description: String,
            createdAt: Int64,
            lastCommittedAt: Int64,
            isArchived: Bool,
            protectionStatus: ElevenLabs.AgentBranchResponse.ProtectionStatus? = nil,
            autoRebase: Bool? = nil,
            syncStatus: ElevenLabs.BranchSyncStatus? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            currentLivePercentage: Double? = nil,
            parentBranch: ElevenLabs.AgentBranchBasicInfo? = nil,
            mostRecentVersions: [ElevenLabs.AgentVersionMetadata]? = nil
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
            self.parentBranch = parentBranch
            self.mostRecentVersions = mostRecentVersions
        }
    }
}

extension ElevenLabs.AgentBranchResponse.ProtectionStatus {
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

extension ElevenLabs.AgentBranchResponse {
    public enum ProtectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case writerPermsRequired
        case adminPermsRequired
        case other(String)
    }
}
