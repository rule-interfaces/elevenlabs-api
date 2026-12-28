public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis {
    public struct Evaluations: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis {
    public var evaluations: ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations { .init(contract: contract, conversationId: conversationId) }
}
