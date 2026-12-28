public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct SingleUseToken: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var singleUseToken: ElevenLabs.Path.V1.SingleUseToken { .init(contract: contract) }
}
