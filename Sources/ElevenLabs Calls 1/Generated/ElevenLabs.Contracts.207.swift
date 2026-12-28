public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Conversations {
    public struct Messages: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversations {
    public var messages: ElevenLabs.Path.V1.Convai.Conversations.Messages { .init(contract: contract) }
}
