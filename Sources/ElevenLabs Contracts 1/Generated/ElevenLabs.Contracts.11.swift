public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whatsapp: Whatsapp.Interface, Sendable {
        public protocol Interface {
            var outboundCall: ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall { get }
            var outboundMessage: ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Whatsapp: HTTP.Interface {}
