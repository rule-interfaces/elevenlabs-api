public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription {
    public struct CancelDowngrade: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription {
    public var cancelDowngrade: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.CancelDowngrade { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.CancelDowngrade {
    public func create() async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.reseller.workspaces.subscription.cancelDowngrade.create(workspaceId: self.workspaceId)
    }
}
