import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.User {
    public struct UsageLimit: Sendable {
        package let contract: ElevenLabsContracts.API
        package let userId: String
    }
}

extension ElevenLabs.Path.V1.Workspace.User {
    public var usageLimit: ElevenLabs.Path.V1.Workspace.User.UsageLimit { .init(contract: contract, userId: userId) }
}

extension ElevenLabs.Path.V1.Workspace.User.UsageLimit {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetMemberUsageLimitResponseModel { try await self.contract.v1.workspace.members.usageLimit.get(userId: self.userId) }

    public func replace(usageLimit: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateMemberUsageLimitResponseModel {
        try await self.contract.v1.workspace.members.usageLimit.replace(userId: self.userId, ElevenLabsContracts4.V1.Workspace.Members.UsageLimit.Request.Replace(usageLimit: usageLimit))
    }
}
