public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Conversation: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var conversation: ElevenLabs.Path.V1.Convai.Conversation { .init(contract: contract) }
}
