public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var liveCount: ElevenLabsContracts2.V1.Convai.Analytics.LiveCount { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Analytics: HTTP.Interface {}
