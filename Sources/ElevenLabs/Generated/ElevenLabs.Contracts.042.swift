public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Summary: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var summary: ElevenLabs.Path.V1.Convai.ConversationStep.Summary { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Summary {
    public func get(maxMessages: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationSummaryResponseModel {
        try await self.contract.v1.convai.conversations.summary.get(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request.GetQuery(maxMessages: maxMessages)
        )
    }
}
