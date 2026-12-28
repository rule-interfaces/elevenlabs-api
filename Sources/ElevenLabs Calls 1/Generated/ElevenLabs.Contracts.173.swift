public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct MergeProposals: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var mergeProposals: ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposals { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.MergeProposals {
    public func list(
        status: ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery.Status? = nil,
        sourceBranchId: String? = nil,
        targetBranchId: String? = nil,
        search: String? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultAgentMergeProposalResponse {
        try await self.contract.v1.convai.agents.mergeProposals.list(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.ListQuery(
                status: status,
                sourceBranchId: sourceBranchId,
                targetBranchId: targetBranchId,
                search: search,
                pageSize: pageSize,
                cursor: cursor
            )
        )
    }

    public func create(
        sourceBranchId: String,
        targetBranchId: String,
        title: String,
        description: String? = nil,
        requestedReviewerUserIds: [String]? = nil,
        issueId: String? = nil,
        triageTicketId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentMergeProposalResponseModel {
        try await self.contract.v1.convai.agents.mergeProposals.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.MergeProposals.Request.Create(
                sourceBranchId: sourceBranchId,
                targetBranchId: targetBranchId,
                title: title,
                description: description,
                requestedReviewerUserIds: requestedReviewerUserIds,
                issueId: issueId,
                triageTicketId: triageTicketId
            )
        )
    }
}
