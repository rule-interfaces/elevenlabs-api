public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public struct Invoices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public var invoices: ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoices { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoices {
    public func list(cursor: String? = nil, pageSize: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerInvoicesResponse {
        try await self.contract.v1.reception.reseller.billing.invoices.list(ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request.ListQuery(cursor: cursor, pageSize: pageSize))
    }
}
