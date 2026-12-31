public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai {
    public struct BatchCalling: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var batchCalling: ElevenLabs.Path.V1.Convai.BatchCalling { .init(contract: contract) }
}
