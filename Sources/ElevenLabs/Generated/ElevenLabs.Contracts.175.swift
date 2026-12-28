public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription {
    public struct Restore: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription {
    public var restore: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.Restore { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription.Restore {
    public func create() async throws(ElevenLabs.Failure) -> [String: String] { try await self.contract.v1.reception.reseller.workspaces.subscription.restore.create(workspaceId: self.workspaceId) }
}
