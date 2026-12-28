public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Turn: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
        package let turnId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public func turn(_ turnId: String) -> ElevenLabs.Path.V1.Convai.ConversationStep.Turn { .init(contract: contract, conversationId: conversationId, turnId: turnId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Turn {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTurn {
        try await self.contract.v1.convai.conversations.turns.get(conversationId: self.conversationId, turnId: self.turnId)
    }
}
