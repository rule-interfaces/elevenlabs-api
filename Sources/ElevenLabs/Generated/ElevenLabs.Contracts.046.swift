public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Messages: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var messages: ElevenLabs.Path.V1.Convai.ConversationStep.Messages { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Messages {
    public func callAsFunction(
        input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input],
        background: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTurn {
        try await self.contract.v1.convai.conversations.messages(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction(input: input, background: background)
        ).body
    }

    public func reply(
        input: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction.Input],
        background: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts1.V1.Convai.Conversations.Messages.Reply.CallAsFunctionHeaders, ElevenLabs.ConversationTurn> {
        try await self.contract.v1.convai.conversations.messages(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.Messages.RequestValues.CallAsFunction(input: input, background: background)
        )
    }
}
