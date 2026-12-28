public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai {
    public struct Realtime: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var realtime: ElevenLabs.Path.V1.Convai.Realtime { .init(contract: contract) }
}
