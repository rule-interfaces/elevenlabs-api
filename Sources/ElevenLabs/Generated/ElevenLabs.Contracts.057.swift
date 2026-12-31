public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.Convai.ConversationStep.Turn {
    public struct Events: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
        package let turnId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Turn {
    public var events: ElevenLabs.Path.V1.Convai.ConversationStep.Turn.Events { .init(contract: contract, conversationId: conversationId, turnId: turnId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Turn.Events {
    public func get(lastEventId: String? = nil) async throws(ElevenLabs.Failure) -> HTTP.Stream<ElevenLabs.StreamEnvelope, ElevenLabs.Failure> {
        try await self.contract.v1.convai.conversations.turns.events.get(
            conversationId: self.conversationId,
            turnId: self.turnId,
            ElevenLabsContracts1.V1.Convai.Conversations.Turns.Events.Request.GetHeaders(lastEventId: lastEventId)
        )
    }
}
