public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Productions: Productions.Interface, Sendable {
        public protocol Interface {
            var orders: ElevenLabsContracts4.V1.Productions.Orders { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Productions: HTTP.Interface {}
