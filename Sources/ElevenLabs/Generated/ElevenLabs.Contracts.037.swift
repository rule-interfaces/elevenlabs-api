public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.Realtime {
    public struct Conversation: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime {
    public func conversation(_ conversationId: String) -> ElevenLabs.Path.V1.Convai.Realtime.Conversation { .init(contract: contract, conversationId: conversationId) }
}
