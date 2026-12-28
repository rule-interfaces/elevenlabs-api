public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func delete(workspaceId: String, userId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "team/members"
        \.userId
    }
}
