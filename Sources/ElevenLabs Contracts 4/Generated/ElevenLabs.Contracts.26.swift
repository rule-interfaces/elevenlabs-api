public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace.Invites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddWorkspaceInviteResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Invites.Add: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Invites.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/invites/add"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Invites.Add {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Invites.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var workspacePermission: String?
        public var seatType: ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.SeatType?
        public var groupIds: [String]?
        public var usageLimit: Int64?

        public init(
            email: String,
            workspacePermission: String? = nil,
            seatType: ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.SeatType? = nil,
            groupIds: [String]? = nil,
            usageLimit: Int64? = nil
        ) {
            self.email = email
            self.workspacePermission = workspacePermission
            self.seatType = seatType
            self.groupIds = groupIds
            self.usageLimit = usageLimit
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.SeatType {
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

extension ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create {
    public enum SeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
