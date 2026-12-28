public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var usageLimit: ElevenLabsContracts4.V1.Workspace.Members.UsageLimit { get }
            func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.WorkspaceMemberResponseModel]
            func create(_ request: ElevenLabsContracts4.V1.Workspace.Members.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateWorkspaceMemberResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/members"
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/members"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Members.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var isLocked: Bool?
        public var workspaceRole: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceRole?
        public var workspaceSeatType: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceSeatType?
        public var allowDowngradeToBasicSeat: Bool?

        public init(
            email: String,
            isLocked: Bool? = nil,
            workspaceRole: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceRole? = nil,
            workspaceSeatType: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceSeatType? = nil,
            allowDowngradeToBasicSeat: Bool? = nil
        ) {
            self.email = email
            self.isLocked = isLocked
            self.workspaceRole = workspaceRole
            self.workspaceSeatType = workspaceSeatType
            self.allowDowngradeToBasicSeat = allowDowngradeToBasicSeat
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            case "workspace_lite_member": .workspaceLiteMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .workspaceLiteMember: "workspace_lite_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceSeatType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            case "workspace_lite_member": .workspaceLiteMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .workspaceLiteMember: "workspace_lite_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.Request.Create {
    public enum WorkspaceRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Members.Request.Create {
    public enum WorkspaceSeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
