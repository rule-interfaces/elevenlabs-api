public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SipTrunk: SipTrunk.Interface, Sendable {
        public protocol Interface {
            var outboundCall: ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.SipTrunk: HTTP.Interface {}
