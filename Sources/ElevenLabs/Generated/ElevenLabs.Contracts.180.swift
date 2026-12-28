public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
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

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create
    ) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.invites.create(headers, request)
    }

    public func delete(
        _ headers: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Delete
    ) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.invites.delete(headers, request)
    }
}
