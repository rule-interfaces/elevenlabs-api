public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites {
    public struct Revoke: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites {
    public var revoke: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites.Revoke { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites.Revoke {
    public func create(email: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse {
        try await self.contract.v1.reception.reseller.workspaces.team.invites.revoke.create(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Revoke.Request.Create(email: email)
        )
    }
}
