public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct Workspace: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var workspace: ElevenLabs.Path.V1.Workspace { .init(contract: contract) }
}
