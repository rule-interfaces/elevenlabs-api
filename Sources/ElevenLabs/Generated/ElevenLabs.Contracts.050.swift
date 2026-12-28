public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Analysis: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var analysis: ElevenLabs.Path.V1.Convai.ConversationStep.Analysis { .init(contract: contract, conversationId: conversationId) }
}
