public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1.Workspace.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var usageByProductOverTime: ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Analytics.Query: HTTP.Interface {}
