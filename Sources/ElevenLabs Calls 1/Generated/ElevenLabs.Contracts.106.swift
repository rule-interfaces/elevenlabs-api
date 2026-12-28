public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Workspaces {
    public struct ApiKeys: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspaces {
    public var apiKeys: ElevenLabs.Path.V1.Workspaces.ApiKeys { .init(contract: contract) }
}
