public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Support.Requesters {
    public struct Sync: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support.Requesters {
    public var sync: ElevenLabs.Path.V1.Support.Requesters.Sync { .init(contract: contract) }
}
