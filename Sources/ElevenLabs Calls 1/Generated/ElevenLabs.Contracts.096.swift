public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct ContentProvenance: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var contentProvenance: ElevenLabs.Path.V1.ContentProvenance { .init(contract: contract) }
}
