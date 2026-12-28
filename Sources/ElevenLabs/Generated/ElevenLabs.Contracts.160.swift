public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct Billing: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var billing: ElevenLabs.Path.V1.Reception.Reseller.Billing { .init(contract: contract) }
}
