public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Workspace {
    public struct AuthConnection: Sendable {
        package let contract: ElevenLabsContracts.API
        package let authConnectionId: String
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public func authConnection(_ authConnectionId: String) -> ElevenLabs.Path.V1.Workspace.AuthConnection { .init(contract: contract, authConnectionId: authConnectionId) }
}

extension ElevenLabs.Path.V1.Workspace.AuthConnection {
    public func update(
        _ request: ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.UpdateBody
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Update {
        try await self.contract.v1.workspace.authConnections.update(authConnectionId: self.authConnectionId, request)
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.workspace.authConnections.delete(authConnectionId: self.authConnectionId) }
}
