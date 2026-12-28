public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public struct BillingPeriods: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public var billingPeriods: ElevenLabs.Path.V1.Reception.Reseller.Workspace.BillingPeriods { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.BillingPeriods {
    public func get(periods: Int64? = nil, endedAfterUnix: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceBillingPeriods {
        try await self.contract.v1.reception.reseller.workspaces.billingPeriods.get(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.GetQuery(periods: periods, endedAfterUnix: endedAfterUnix)
        )
    }
}
