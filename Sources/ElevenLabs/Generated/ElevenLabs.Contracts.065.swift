public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct Chunk: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var chunk: ElevenLabs.Path.V1.Convai.Documentation.Chunk { .init(contract: contract, documentationId: documentationId) }
}
