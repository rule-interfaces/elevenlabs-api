public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Studio: Studio.Interface, Sendable {
        public protocol Interface {
            var podcasts: ElevenLabsContracts3.V1.Studio.Podcasts { get }
            var projects: ElevenLabsContracts3.V1.Studio.Projects { get }
        }
    }
}

extension ElevenLabsContracts3.V1.Studio: HTTP.Interface {}
