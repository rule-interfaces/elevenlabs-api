public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct Reception: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var reception: ElevenLabs.Path.V1.Reception { .init(contract: contract) }
}
