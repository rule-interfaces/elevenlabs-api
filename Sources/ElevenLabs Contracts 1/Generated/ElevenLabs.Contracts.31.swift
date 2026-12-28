public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            var mergePreview: ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview { get }
            var rebasePreview: ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview { get }
            var procedures: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures { get }
            func list(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListResponseAgentBranchSummary
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentBranchResponseModel
            func get(agentId: String, branchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentBranchResponse
            func update(agentId: String, branchId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentBranchResponse
            func merge(
                agentId: String,
                sourceBranchId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.MergeQuery,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Merge
            ) async throws(ElevenLabs.Failure) -> JSON
            func rebase(
                agentId: String,
                branchId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.RebaseQuery,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Rebase
            ) async throws(ElevenLabs.Failure) -> JSON
            func revert(agentId: String, branchId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Revert) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        \.sourceBranchId
        "merge"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.MergeQuery.self)
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Merge.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Rebase: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "rebase"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.RebaseQuery.self)
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Rebase.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Revert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "revert"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Revert.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeArchived: Bool?
        public var limit: Int64?
        public var page: Int64?
        public var includeCommitStatus: Bool?

        public init(includeArchived: Bool? = nil, limit: Int64? = nil, page: Int64? = nil, includeCommitStatus: Bool? = nil) {
            self.includeArchived = includeArchived
            self.limit = limit
            self.page = page
            self.includeCommitStatus = includeCommitStatus
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var parentVersionId: String
        public var name: String
        public var description: String
        public var conversationConfig: JSON?
        public var platformSettings: JSON?
        public var workflow: ElevenLabs.AgentWorkflowRequestModel?
        public var includeDraft: Bool?

        public init(
            parentVersionId: String,
            name: String,
            description: String,
            conversationConfig: JSON? = nil,
            platformSettings: JSON? = nil,
            workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
            includeDraft: Bool? = nil
        ) {
            self.parentVersionId = parentVersionId
            self.name = name
            self.description = description
            self.conversationConfig = conversationConfig
            self.platformSettings = platformSettings
            self.workflow = workflow
            self.includeDraft = includeDraft
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var isArchived: Bool?
        public var protectionStatus: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.ProtectionStatus?
        public var autoRebase: Bool?
        public var syncBranchId: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            isArchived: Bool? = nil,
            protectionStatus: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.ProtectionStatus? = nil,
            autoRebase: Bool? = nil,
            syncBranchId: String? = nil
        ) {
            self.name = name
            self.description = description
            self.isArchived = isArchived
            self.protectionStatus = protectionStatus
            self.autoRebase = autoRebase
            self.syncBranchId = syncBranchId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MergeQuery: Hashable, Sendable, Form.Coded {
        public var targetBranchId: String

        public init(targetBranchId: String) {
            self.targetBranchId = targetBranchId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var archiveSourceBranch: Bool?
        public var force: Bool?
        public var conflictResolutions: [ElevenLabs.ConflictResolution]?
        public var sourceTipId: String?
        public var targetTipId: String?

        public init(archiveSourceBranch: Bool? = nil, force: Bool? = nil, conflictResolutions: [ElevenLabs.ConflictResolution]? = nil, sourceTipId: String? = nil, targetTipId: String? = nil) {
            self.archiveSourceBranch = archiveSourceBranch
            self.force = force
            self.conflictResolutions = conflictResolutions
            self.sourceTipId = sourceTipId
            self.targetTipId = targetTipId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RebaseQuery: Hashable, Sendable, Form.Coded {
        public var sourceBranchId: String?

        public init(sourceBranchId: String? = nil) {
            self.sourceBranchId = sourceBranchId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rebase: Hashable, Sendable, JSON.Coded {
        public var conflictResolutions: [ElevenLabs.ConflictResolution]?
        public var branchTipId: String?
        public var sourceTipId: String?

        public init(conflictResolutions: [ElevenLabs.ConflictResolution]? = nil, branchTipId: String? = nil, sourceTipId: String? = nil) {
            self.conflictResolutions = conflictResolutions
            self.branchTipId = branchTipId
            self.sourceTipId = sourceTipId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revert: Hashable, Sendable, JSON.Coded {
        public var versionId: String
        public var expectedTipVersionId: String

        public init(versionId: String, expectedTipVersionId: String) {
            self.versionId = versionId
            self.expectedTipVersionId = expectedTipVersionId
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.ProtectionStatus {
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

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update {
    public enum ProtectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case writerPermsRequired
        case adminPermsRequired
        case other(String)
    }
}
