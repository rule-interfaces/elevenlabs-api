public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Conversation: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func conversation(_ conversationId: String) -> ElevenLabs.Path.V1.Reception.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Reception.Conversation {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationDetail {
        try await self.contract.v1.reception.conversations.get(conversationId: self.conversationId, ElevenLabsContracts5.V1.Reception.Conversations.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
