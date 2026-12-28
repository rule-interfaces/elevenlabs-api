public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Voices.Collection {
    public struct Voice: Sendable {
        package let contract: ElevenLabsContracts.API
        package let collectionId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Collection {
    public var voice: ElevenLabs.Path.V1.Voices.Collection.Voice { .init(contract: contract, collectionId: collectionId) }
}
