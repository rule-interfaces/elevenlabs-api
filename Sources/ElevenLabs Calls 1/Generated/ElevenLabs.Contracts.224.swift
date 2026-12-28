public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Analytics: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var analytics: ElevenLabs.Path.V1.Convai.Analytics { .init(contract: contract) }
}
