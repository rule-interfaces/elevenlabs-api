public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public struct Query: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public var query: ElevenLabs.Path.V1.Workspace.Analytics.Query { .init(contract: contract) }
}
