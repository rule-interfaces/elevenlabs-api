public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var create: ElevenLabsContracts1.V1.Convai.Agents.Create { get }
            var summaries: ElevenLabsContracts1.V1.Convai.Agents.Summaries { get }
            var subagentDependents: ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents { get }
            var widget: ElevenLabsContracts1.V1.Convai.Agents.Widget { get }
            var link: ElevenLabsContracts1.V1.Convai.Agents.Link { get }
            var holdAudio: ElevenLabsContracts1.V1.Convai.Agents.HoldAudio { get }
            var simulateConversation: ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation { get }
            var issues: ElevenLabsContracts1.V1.Convai.Agents.Issues { get }
            var triageTickets: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets { get }
            var topics: ElevenLabsContracts1.V1.Convai.Agents.Topics { get }
            var branches: ElevenLabsContracts1.V1.Convai.Agents.Branches { get }
            var versions: ElevenLabsContracts1.V1.Convai.Agents.Versions { get }
            var deployments: ElevenLabsContracts1.V1.Convai.Agents.Deployments { get }
            var drafts: ElevenLabsContracts1.V1.Convai.Agents.Drafts { get }
            var mergeProposals: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals { get }
            var userMemory: ElevenLabsContracts1.V1.Convai.Agents.UserMemory { get }
            func get(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentResponseModel
            func update(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Request.UpdateQuery,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentResponseModel
            func delete(
                agentId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Request.DeleteQuery
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func avatar(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar) async throws(ElevenLabs.Failure) -> ElevenLabs.PostAgentAvatarResponseModel
            func list(_ query: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentsPageResponseModel
            func duplicate(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Request.Duplicate) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentResponseModel
            func runTests(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.Request.RunTests) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/agents/summaries")
        "v1/convai/agents"
        \.agentId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/agents"
        \.agentId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Request.UpdateQuery.self)
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Avatar: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "avatar"
        HTTP.Body.multipart(ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "duplicate"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Request.Duplicate.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.RunTests: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "run-tests"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Request.RunTests.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var versionId: String?
        public var branchId: String?
        public var includeProcedureGeneratedWorkflowElements: Bool?

        public init(versionId: String? = nil, branchId: String? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) {
            self.versionId = versionId
            self.branchId = branchId
            self.includeProcedureGeneratedWorkflowElements = includeProcedureGeneratedWorkflowElements
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var enableVersioningIfNotEnabled: Bool?
        public var branchId: String?
        public var includeProcedureGeneratedWorkflowElements: Bool?

        public init(enableVersioningIfNotEnabled: Bool? = nil, branchId: String? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) {
            self.enableVersioningIfNotEnabled = enableVersioningIfNotEnabled
            self.branchId = branchId
            self.includeProcedureGeneratedWorkflowElements = includeProcedureGeneratedWorkflowElements
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput?
        public var platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel?
        public var workflow: ElevenLabs.AgentWorkflowRequestModel?
        public var name: String?
        public var tags: [String]?
        public var versionDescription: String?
        public var procedures: [String: ElevenLabs.ProcedureVersionRef]?

        @inline(never)
        public init(
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput? = nil,
            platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel? = nil,
            workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
            name: String? = nil,
            tags: [String]? = nil,
            versionDescription: String? = nil,
            procedures: [String: ElevenLabs.ProcedureVersionRef]? = nil
        ) {
            self.conversationConfig = conversationConfig
            self.platformSettings = platformSettings
            self.workflow = workflow
            self.name = name
            self.tags = tags
            self.versionDescription = versionDescription
            self.procedures = procedures
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    public struct Avatar: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var avatarFile: HTTP.Body.Multipart.File

        public init(avatarFile: HTTP.Body.Multipart.File) {
            self.avatarFile = avatarFile
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var archived: Bool?
        public var showOnlyOwnedAgents: Bool?
        public var createdByUserId: String?
        public var tags: [String]?
        public var sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortDirection?
        public var sortBy: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortBy?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            search: String? = nil,
            archived: Bool? = nil,
            showOnlyOwnedAgents: Bool? = nil,
            createdByUserId: String? = nil,
            tags: [String]? = nil,
            sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortDirection? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortBy? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.search = search
            self.archived = archived
            self.showOnlyOwnedAgents = showOnlyOwnedAgents
            self.createdByUserId = createdByUserId
            self.tags = tags
            self.sortDirection = sortDirection
            self.sortBy = sortBy
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunTests: Hashable, Sendable, JSON.Coded {
        public var tests: [ElevenLabs.SingleTestRunRequestModel]
        public var name: String?
        public var agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel?
        public var branchId: String?
        public var repeatCount: Int64?

        @inline(never)
        public init(
            tests: [ElevenLabs.SingleTestRunRequestModel],
            name: String? = nil,
            agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel? = nil,
            branchId: String? = nil,
            repeatCount: Int64? = nil
        ) {
            self.tests = tests
            self.name = name
            self.agentConfigOverride = agentConfigOverride
            self.branchId = branchId
            self.repeatCount = repeatCount
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let avatarFile = files["avatar_file"]?.first else { return nil }
        self.init(avatarFile: avatarFile)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["avatar_file"] = [avatarFile]
        return parts
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case callCount7D = "call_count_7d"
    }
}
