public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Dubbing {
    public struct Resource: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Dubbing {
    public var resource: ElevenLabs.Path.V1.Dubbing.Resource { .init(contract: contract) }
}
