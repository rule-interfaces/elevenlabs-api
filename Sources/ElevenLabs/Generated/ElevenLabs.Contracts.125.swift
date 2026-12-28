public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct Flows: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var flows: ElevenLabs.Path.V1.Flows { .init(contract: contract) }
}
