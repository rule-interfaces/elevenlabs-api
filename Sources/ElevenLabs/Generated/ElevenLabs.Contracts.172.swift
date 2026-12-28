public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public struct Members: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team {
    public var members: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Team.Members { .init(contract: contract, workspaceId: workspaceId) }
}
