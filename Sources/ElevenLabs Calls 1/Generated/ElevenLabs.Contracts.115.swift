import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Workspace {
    public struct Invites: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var invites: ElevenLabs.Path.V1.Workspace.Invites { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Invites {
    public func delete(email: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceInviteResponseModel {
        try await self.contract.v1.workspace.invites.delete(ElevenLabsContracts4.V1.Workspace.Invites.Request.Delete(email: email))
    }
}
