public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct Productions: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var productions: ElevenLabs.Path.V1.Productions { .init(contract: contract) }
}
