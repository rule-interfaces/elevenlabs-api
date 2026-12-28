public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exotel: Exotel.Interface, Sendable {
        public protocol Interface {
            var outboundCall: ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Exotel: HTTP.Interface {}
