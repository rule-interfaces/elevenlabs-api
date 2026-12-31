public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5

extension ElevenLabs.Path.V1.Reception.Team {
    public struct User: Sendable {
        package let contract: ElevenLabsContracts.API
        package let userId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Team {
    public func user(_ userId: String) -> ElevenLabs.Path.V1.Reception.Team.User { .init(contract: contract, userId: userId) }
}

extension ElevenLabs.Path.V1.Reception.Team.User {
    public func update(role: ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.Role, xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.members.update(
            userId: self.userId,
            ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update(role: role)
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.team.members.delete(userId: self.userId, ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
