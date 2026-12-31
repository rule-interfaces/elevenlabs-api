public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Productions.Orders {
    public struct Languages: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Productions.Orders {
    public var languages: ElevenLabs.Path.V1.Productions.Orders.Languages { .init(contract: contract) }
}
