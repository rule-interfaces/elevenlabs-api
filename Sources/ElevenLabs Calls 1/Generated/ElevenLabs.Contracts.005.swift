public import ElevenLabs_Types

extension ElevenLabs {
    public struct Path: Sendable {
        package let contract: ElevenLabsContracts.API

        public init(_ api: ElevenLabsContracts.API) { contract = api }
    }
}

extension ElevenLabs.Path {
    public struct V1: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path {
    public var v1: ElevenLabs.Path.V1 { .init(contract: contract) }
}
