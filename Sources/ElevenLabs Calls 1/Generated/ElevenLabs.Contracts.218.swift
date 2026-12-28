public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct V2: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var v2: ElevenLabs.Path.V1.Convai.V2 { .init(contract: contract) }
}
