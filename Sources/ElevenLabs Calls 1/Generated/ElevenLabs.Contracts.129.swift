import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Workspace.Group {
    public struct Members: Sendable {
        package let contract: ElevenLabsContracts.API
        package let groupId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.Group {
    public var members: ElevenLabs.Path.V1.Workspace.Group.Members { .init(contract: contract, groupId: groupId) }
}

extension ElevenLabs.Path.V1.Workspace.Group.Members {
    public func callAsFunction(email: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AddWorkspaceGroupMemberResponseModel {
        try await self.contract.v1.workspace.groups.members(groupId: self.groupId, ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues.CallAsFunction(email: email))
    }
}
