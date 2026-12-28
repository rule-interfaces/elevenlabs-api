public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Workspace {
    public struct AuthConnections: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var authConnections: ElevenLabs.Path.V1.Workspace.AuthConnections { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.AuthConnections {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ListAuthConnectionsResponse { try await self.contract.v1.workspace.authConnections.list() }

    public func create(
        _ request: ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.CreateBody
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Create {
        try await self.contract.v1.workspace.authConnections.create(request)
    }
}
