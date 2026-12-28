public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var invoices: ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices { get }
            var upcoming: ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing: HTTP.Interface {}
