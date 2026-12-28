public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct Support: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var support: ElevenLabs.Path.V1.Support { .init(contract: contract) }
}
