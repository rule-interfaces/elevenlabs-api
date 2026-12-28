public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Twilio: Twilio.Interface, Sendable {
        public protocol Interface {
            var outboundCall: ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall { get }
            var registerCall: ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Twilio: HTTP.Interface {}
