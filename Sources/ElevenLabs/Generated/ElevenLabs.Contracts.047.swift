public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.Convai.ConversationStep.Messages {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Messages {
    public var stream: ElevenLabs.Path.V1.Convai.ConversationStep.Messages.Stream { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Messages.Stream {
    public func create(
        input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create.Input]
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<ElevenLabs.StreamEnvelope, ElevenLabs.Failure> {
        try await self.contract.v1.convai.conversations.messages.stream.create(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.Messages.Stream.Request.Create(input: input)
        )
    }
}
