public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reseller: Reseller.Interface, Sendable {
        public protocol Interface {
            var workspaces: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces { get }
            var tierLadder: ElevenLabsContracts5.V1.Reception.Reseller.TierLadder { get }
            var emailBranding: ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding { get }
            var welcomeEmail: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail { get }
            var billing: ElevenLabsContracts5.V1.Reception.Reseller.Billing { get }
            var bulkOperations: ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller: HTTP.Interface {}
