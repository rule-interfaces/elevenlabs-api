public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai {
    public struct SipTrunk: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var sipTrunk: ElevenLabs.Path.V1.Convai.SipTrunk { .init(contract: contract) }
}
