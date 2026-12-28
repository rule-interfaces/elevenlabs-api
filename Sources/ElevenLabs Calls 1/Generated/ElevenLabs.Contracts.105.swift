public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct Workspaces: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var workspaces: ElevenLabs.Path.V1.Workspaces { .init(contract: contract) }
}
