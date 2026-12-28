public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis {
    public struct Run: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis {
    public var run: ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Run { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Run {
    public func create() async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel {
        try await self.contract.v1.convai.conversations.analysis.run.create(conversationId: self.conversationId)
    }
}
