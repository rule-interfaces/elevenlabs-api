public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public struct Team: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public var team: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceTeamResponse {
        try await self.contract.v1.reception.reseller.workspaces.team.get(workspaceId: self.workspaceId)
    }
}
