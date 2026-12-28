public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspace: Workspace.Interface, Sendable {
        public protocol Interface {
            var auditLogs: ElevenLabsContracts4.V1.Workspace.AuditLogs { get }
            var authConnections: ElevenLabsContracts4.V1.Workspace.AuthConnections { get }
            var groups: ElevenLabsContracts4.V1.Workspace.Groups { get }
            var invites: ElevenLabsContracts4.V1.Workspace.Invites { get }
            var members: ElevenLabsContracts4.V1.Workspace.Members { get }
            var resources: ElevenLabsContracts4.V1.Workspace.Resources { get }
            var webhooks: ElevenLabsContracts4.V1.Workspace.Webhooks { get }
            var analytics: ElevenLabsContracts4.V1.Workspace.Analytics { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace: HTTP.Interface {}
