public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations {
    public struct Run: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations {
    public var run: ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations.Run { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Analysis.Evaluations.Run {
    public func create(
        evaluationId: String,
        scope: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create.Scope? = nil,
        evaluatedAgentId: String? = nil,
        evaluatedBranchId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel {
        try await self.contract.v1.convai.conversations.analysis.evaluations.run.create(
            conversationId: self.conversationId,
            ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run.Request.Create(
                evaluationId: evaluationId,
                scope: scope,
                evaluatedAgentId: evaluatedAgentId,
                evaluatedBranchId: evaluatedBranchId
            )
        )
    }
}
