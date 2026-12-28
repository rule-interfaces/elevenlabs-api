public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Team {
    public struct Members: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Team {
    public var members: ElevenLabs.Path.V1.Reception.Team.Members { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Team.Members {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionTeamMemberResponse] {
        try await self.contract.v1.reception.team.members.list(ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
