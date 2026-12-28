public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1.Support.Requesters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            var slack: ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Requesters.Sync: HTTP.Interface {}
