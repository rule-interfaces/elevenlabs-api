public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace {
    public struct Group: Sendable {
        package let contract: ElevenLabsContracts.API
        package let groupId: String
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public func group(_ groupId: String) -> ElevenLabs.Path.V1.Workspace.Group { .init(contract: contract, groupId: groupId) }
}
