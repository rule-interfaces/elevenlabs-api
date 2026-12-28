public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct ConversationStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func conversation(_ conversationId: String) -> ElevenLabs.Path.V1.Convai.ConversationStep { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public func get(format: ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.Format? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel {
        try await self.contract.v1.convai.conversations.get(conversationId: self.conversationId, ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery(format: format))
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.conversations.delete(conversationId: self.conversationId) }

    public func feedback(feedback: ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.FeedbackValue? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.conversations.feedback(conversationId: self.conversationId, ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback(feedback: feedback))
    }

    public func stop(_ request: ElevenLabs.StopConversationTurnRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTurn {
        try await self.contract.v1.convai.conversations.stop(conversationId: self.conversationId, request).body
    }

    public func stopReply(
        _ request: ElevenLabs.StopConversationTurnRequest
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders, ElevenLabs.ConversationTurn> {
        try await self.contract.v1.convai.conversations.stop(conversationId: self.conversationId, request)
    }
}
