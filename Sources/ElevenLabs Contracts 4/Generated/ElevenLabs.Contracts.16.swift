public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var apiKeys: ElevenLabsContracts4.V1.Workspaces.ApiKeys { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Workspaces: HTTP.Interface {}
