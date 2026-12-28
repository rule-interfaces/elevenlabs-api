public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Tags: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var tags: ElevenLabs.Path.V1.Convai.ConversationStep.Tags { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Tags {
    public func create(tagIds: [String]) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.convai.conversations.tags.create(conversationId: self.conversationId, ElevenLabsContracts1.V1.Convai.Conversations.Tags.Request.Create(tagIds: tagIds))
    }
}
