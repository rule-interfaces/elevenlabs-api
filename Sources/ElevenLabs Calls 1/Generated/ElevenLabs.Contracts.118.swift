public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace {
    public struct Members: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var members: ElevenLabs.Path.V1.Workspace.Members { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Members {
    public func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.WorkspaceMemberResponseModel] { try await self.contract.v1.workspace.members.list() }

    public func create(
        email: String,
        isLocked: Bool? = nil,
        workspaceRole: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceRole? = nil,
        workspaceSeatType: ElevenLabsContracts4.V1.Workspace.Members.Request.Create.WorkspaceSeatType? = nil,
        allowDowngradeToBasicSeat: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateWorkspaceMemberResponseModel {
        try await self.contract.v1.workspace.members.create(
            ElevenLabsContracts4.V1.Workspace.Members.Request.Create(
                email: email,
                isLocked: isLocked,
                workspaceRole: workspaceRole,
                workspaceSeatType: workspaceSeatType,
                allowDowngradeToBasicSeat: allowDowngradeToBasicSeat
            )
        )
    }
}
