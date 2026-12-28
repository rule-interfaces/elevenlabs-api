public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Reception.Conversation {
    public struct Recording: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Conversation {
    public var recording: ElevenLabs.Path.V1.Reception.Conversation.Recording { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Reception.Conversation.Recording {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.reception.conversations.recording.get(
            conversationId: self.conversationId,
            ElevenLabsContracts5.V1.Reception.Conversations.Recording.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
