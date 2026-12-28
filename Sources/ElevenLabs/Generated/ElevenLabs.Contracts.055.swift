public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Tag: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
        package let tagId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public func tag(_ tagId: String) -> ElevenLabs.Path.V1.Convai.ConversationStep.Tag { .init(contract: contract, conversationId: conversationId, tagId: tagId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Tag {
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.conversations.tags.delete(conversationId: self.conversationId, tagId: self.tagId) }
}
