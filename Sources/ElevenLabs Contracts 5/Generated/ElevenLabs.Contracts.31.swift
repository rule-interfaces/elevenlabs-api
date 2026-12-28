public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            var resend: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend { get }
            var revoke: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke { get }
            func create(
                workspaceId: String,
                _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "team/invites"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.Role?

        public init(email: String, role: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.Role? = nil) {
            self.email = email
            self.role = role
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case other(String)
    }
}
