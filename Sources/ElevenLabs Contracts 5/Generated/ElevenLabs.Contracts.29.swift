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
    public struct Resend: Resend.Interface, Sendable {
        public protocol Interface {
            func create(
                workspaceId: String,
                _ request: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "team/invites/resend"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Resend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
