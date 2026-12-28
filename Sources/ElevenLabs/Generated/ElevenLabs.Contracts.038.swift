public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Convai.Realtime.Conversation {
    public struct ConversationGroup: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime.Conversation {
    public var conversationGroup: ElevenLabs.Path.V1.Convai.Realtime.Conversation.ConversationGroup { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.Realtime.Conversation.ConversationGroup {
    public func replace(conversationGroupId: String) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.realtime.conversations.conversationGroup.replace(
            conversationId: self.conversationId,
            ElevenLabsContracts2.V1.Convai.Realtime.Conversations.ConversationGroup.Request.Replace(conversationGroupId: conversationGroupId)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.realtime.conversations.conversationGroup.delete(conversationId: self.conversationId) }
}
