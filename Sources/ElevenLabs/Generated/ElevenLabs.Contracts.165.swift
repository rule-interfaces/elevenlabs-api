public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct Workspace: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public func workspace(_ workspaceId: String) -> ElevenLabs.Path.V1.Reception.Reseller.Workspace { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public func update(metadata: [String: String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceSummary {
        try await self.contract.v1.reception.reseller.workspaces.update(workspaceId: self.workspaceId, ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Update(metadata: metadata))
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceSoftDeleteResponse {
        try await self.contract.v1.reception.reseller.workspaces.delete(workspaceId: self.workspaceId)
    }

    public func completeOnboarding() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceOnboardingResponse {
        try await self.contract.v1.reception.reseller.workspaces.completeOnboarding(workspaceId: self.workspaceId)
    }
}
