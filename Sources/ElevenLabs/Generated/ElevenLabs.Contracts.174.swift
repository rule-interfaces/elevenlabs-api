public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public struct Subscription: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public var subscription: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Subscription {
    public func create(
        tierId: String,
        billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create.BillingPeriod? = nil,
        idempotencyKey: String? = nil
    ) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.reseller.workspaces.subscription.create(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Create(tierId: tierId, billingPeriod: billingPeriod, idempotencyKey: idempotencyKey)
        )
    }

    public func update(
        tierId: String,
        billingPeriod: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update.BillingPeriod? = nil,
        idempotencyKey: String? = nil
    ) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.reseller.workspaces.subscription.update(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.Request.Update(tierId: tierId, billingPeriod: billingPeriod, idempotencyKey: idempotencyKey)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> [String: String] { try await self.contract.v1.reception.reseller.workspaces.subscription.delete(workspaceId: self.workspaceId) }
}
