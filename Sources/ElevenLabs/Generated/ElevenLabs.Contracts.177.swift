public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Team {
    public struct Invites: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Team {
    public var invites: ElevenLabs.Path.V1.Reception.Team.Invites { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Team.Invites {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionTeamInviteResponse] {
        try await self.contract.v1.reception.team.invites.list(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(email: String, xiWorkspaceId: String, role: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.Role? = nil) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.invites.create(
            ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create(email: email, role: role)
        )
    }

    public func delete(email: String, xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.invites.delete(
            ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Delete(email: email)
        )
    }
}
