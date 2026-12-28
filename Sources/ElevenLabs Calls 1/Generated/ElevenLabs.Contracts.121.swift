public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace {
    public struct Analytics: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var analytics: ElevenLabs.Path.V1.Workspace.Analytics { .init(contract: contract) }
}
