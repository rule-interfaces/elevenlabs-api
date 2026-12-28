public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct AudioEffects: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var audioEffects: ElevenLabs.Path.V1.AudioEffects { .init(contract: contract) }
}
