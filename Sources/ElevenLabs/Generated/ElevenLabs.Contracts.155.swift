public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces {
    public struct BillingPeriods: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces {
    public var billingPeriods: ElevenLabs.Path.V1.Reception.Reseller.Workspaces.BillingPeriods { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces.BillingPeriods {
    public func list(
        periods: Int64? = nil,
        endedAfterUnix: Int64? = nil,
        cursor: String? = nil,
        pageSize: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspacesBillingPeriodsResponse {
        try await self.contract.v1.reception.reseller.workspaces.billingPeriods.list(
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.ListQuery(periods: periods, endedAfterUnix: endedAfterUnix, cursor: cursor, pageSize: pageSize)
        )
    }
}
