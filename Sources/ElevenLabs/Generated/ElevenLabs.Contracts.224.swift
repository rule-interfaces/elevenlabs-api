public import ElevenLabs_Calls_1

extension ElevenLabs.Path {
    public struct V2: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path {
    public var v2: ElevenLabs.Path.V2 { .init(contract: contract) }
}
