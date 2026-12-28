public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct SipMessages: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var sipMessages: ElevenLabs.Path.V1.Convai.ConversationStep.SipMessages { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.SipMessages {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSIPLogMessagesResponse {
        try await self.contract.v1.convai.conversations.sipMessages.list(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.SipMessages.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
