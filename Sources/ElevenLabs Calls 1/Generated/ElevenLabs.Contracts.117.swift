public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Workspace.Invites {
    public struct AddBulk: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Invites {
    public var addBulk: ElevenLabs.Path.V1.Workspace.Invites.AddBulk { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Invites.AddBulk {
    public func create(
        emails: [String],
        seatType: ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Request.Create.SeatType? = nil,
        groupIds: [String]? = nil,
        usageLimit: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddWorkspaceInviteResponseModel {
        try await self.contract.v1.workspace.invites.addBulk.create(
            ElevenLabsContracts4.V1.Workspace.Invites.AddBulk.Request.Create(emails: emails, seatType: seatType, groupIds: groupIds, usageLimit: usageLimit)
        )
    }
}
