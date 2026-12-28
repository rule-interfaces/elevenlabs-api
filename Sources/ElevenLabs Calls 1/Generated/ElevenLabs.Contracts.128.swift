public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Group {
    public struct UsageLimit: Sendable {
        package let contract: ElevenLabsContracts.API
        package let groupId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.Group {
    public var usageLimit: ElevenLabs.Path.V1.Workspace.Group.UsageLimit { .init(contract: contract, groupId: groupId) }
}

extension ElevenLabs.Path.V1.Workspace.Group.UsageLimit {
    public func replace(
        usageLimit: ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace.UsageLimit
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateWorkspaceGroupUsageLimitResponseModel {
        try await self.contract.v1.workspace.groups.usageLimit.replace(groupId: self.groupId, ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit.Request.Replace(usageLimit: usageLimit))
    }
}
