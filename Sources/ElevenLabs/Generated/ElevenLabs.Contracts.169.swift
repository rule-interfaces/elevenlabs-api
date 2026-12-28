public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public struct Invites: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public var invites: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Invites {
    public func create(
        email: String,
        role: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create.Role? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse {
        try await self.contract.v1.reception.reseller.workspaces.team.invites.create(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Team.Invites.Request.Create(email: email, role: role)
        )
    }
}
