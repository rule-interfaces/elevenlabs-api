public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public struct User: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
        package let userId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public func user(_ userId: String) -> ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.User { .init(contract: contract, workspaceId: workspaceId, userId: userId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.User {
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse {
        try await self.contract.v1.reception.reseller.workspaces.team.members.delete(workspaceId: self.workspaceId, userId: self.userId)
    }
}
