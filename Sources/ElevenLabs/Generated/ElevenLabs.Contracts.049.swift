public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Turns: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var turns: ElevenLabs.Path.V1.Convai.ConversationStep.Turns { .init(contract: contract, conversationId: conversationId) }
}
