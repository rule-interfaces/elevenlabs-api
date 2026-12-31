public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Reception {
    public struct Team: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var team: ElevenLabs.Path.V1.Reception.Team { .init(contract: contract) }
}
