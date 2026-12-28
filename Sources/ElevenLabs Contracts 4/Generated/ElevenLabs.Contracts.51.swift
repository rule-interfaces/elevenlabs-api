public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Support: Support.Interface, Sendable {
        public protocol Interface {
            var requesters: ElevenLabsContracts4.V1.Support.Requesters { get }
            var tags: ElevenLabsContracts4.V1.Support.Tags { get }
            var slaPolicies: ElevenLabsContracts4.V1.Support.SlaPolicies { get }
            var tickets: ElevenLabsContracts4.V1.Support.Tickets { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Support: HTTP.Interface {}
