public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var invites: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites { get }
            var members: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Members { get }
            func get(workspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "team"
    }
}
