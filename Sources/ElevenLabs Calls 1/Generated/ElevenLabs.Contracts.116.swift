public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Workspace.Invites {
    public struct Add: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Invites {
    public var add: ElevenLabs.Path.V1.Workspace.Invites.Add { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Invites.Add {
    public func create(
        email: String,
        workspacePermission: String? = nil,
        seatType: ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create.SeatType? = nil,
        groupIds: [String]? = nil,
        usageLimit: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddWorkspaceInviteResponseModel {
        try await self.contract.v1.workspace.invites.add.create(
            ElevenLabsContracts4.V1.Workspace.Invites.Add.Request.Create(email: email, workspacePermission: workspacePermission, seatType: seatType, groupIds: groupIds, usageLimit: usageLimit)
        )
    }
}
