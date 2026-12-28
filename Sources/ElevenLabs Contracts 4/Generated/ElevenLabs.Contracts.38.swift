public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var query: ElevenLabsContracts4.V1.Workspace.Analytics.Query { get }
            var usage: ElevenLabsContracts4.V1.Workspace.Analytics.Usage { get }
            var requests: ElevenLabsContracts4.V1.Workspace.Analytics.Requests { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics: HTTP.Interface {}
