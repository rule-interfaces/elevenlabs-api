import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Workspace.Group.Members {
    public struct Remove: Sendable {
        package let contract: ElevenLabsContracts.API
        package let groupId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.Group.Members {
    public var remove: ElevenLabs.Path.V1.Workspace.Group.Members.Remove { .init(contract: contract, groupId: groupId) }
}

extension ElevenLabs.Path.V1.Workspace.Group.Members.Remove {
    public func create(email: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceGroupMemberResponseModel {
        try await self.contract.v1.workspace.groups.members.remove.create(groupId: self.groupId, ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request.Create(email: email))
    }
}
