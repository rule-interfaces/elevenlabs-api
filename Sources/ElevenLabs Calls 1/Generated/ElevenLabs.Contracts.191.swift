public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct MergeProposal: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let mergeProposalId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public func mergeProposal(_ mergeProposalId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposal { .init(contract: contract, agentId: agentId, mergeProposalId: mergeProposalId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposal {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.get(agentId: self.agentId, mergeProposalId: self.mergeProposalId)
    }

    public func update(
        title: String? = nil,
        description: String? = nil,
        requestedReviewerUserIds: [String]? = nil,
        close: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.update(
            agentId: self.agentId,
            mergeProposalId: self.mergeProposalId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Update(title: title, description: description, requestedReviewerUserIds: requestedReviewerUserIds, close: close)
        )
    }

    public func reviews(
        state: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews.State,
        comment: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.reviews(
            agentId: self.agentId,
            mergeProposalId: self.mergeProposalId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Reviews(state: state, comment: comment)
        )
    }

    public func comments(body: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.comments(
            agentId: self.agentId,
            mergeProposalId: self.mergeProposalId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Comments(body: body)
        )
    }

    public func merge(archiveSourceBranch: Bool? = nil, force: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.merge(
            agentId: self.agentId,
            mergeProposalId: self.mergeProposalId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Merge(archiveSourceBranch: archiveSourceBranch, force: force)
        )
    }
}
