public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                workspaceId: String,
                _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "team/invites/revoke"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
