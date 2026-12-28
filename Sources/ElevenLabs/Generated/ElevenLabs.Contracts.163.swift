public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public struct Invoice: Sendable {
        package let contract: ElevenLabsContracts.API
        package let invoiceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public func invoice(_ invoiceId: String) -> ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing.Invoice {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerInvoiceDetail { try await self.contract.v1.reception.reseller.billing.invoices.get(invoiceId: self.invoiceId) }
}
