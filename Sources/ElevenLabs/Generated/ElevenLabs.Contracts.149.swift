public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Reception {
    public struct Reseller: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var reseller: ElevenLabs.Path.V1.Reception.Reseller { .init(contract: contract) }
}
