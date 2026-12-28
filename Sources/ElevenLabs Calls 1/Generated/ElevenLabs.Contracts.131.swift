public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace {
    public struct User: Sendable {
        package let contract: ElevenLabsContracts.API
        package let userId: String
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public func user(_ userId: String) -> ElevenLabs.Path.V1.Workspace.User { .init(contract: contract, userId: userId) }
}
