public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace {
    public struct Resources: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var resources: ElevenLabs.Path.V1.Workspace.Resources { .init(contract: contract) }
}
