public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct Issues: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var issues: ElevenLabs.Path.V1.Convai.Issues { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Issues {
    public func list(
        pageSize: Int64? = nil,
        agentId: String? = nil,
        conversationId: String? = nil,
        status: ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Status? = nil,
        sources: [ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Sources]? = nil,
        priorities: [ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.Priorities]? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery.SortBy? = nil,
        ownerUserId: String? = nil,
        assigneeUserId: String? = nil,
        label: String? = nil,
        mergedIntoIssueId: String? = nil,
        mergedIntoTicketId: String? = nil,
        search: String? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentIssuesPageResponseModel {
        try await self.contract.v1.convai.issues.list(
            ElevenLabsContracts1.V1.Convai.Issues.Request.ListQuery(
                pageSize: pageSize,
                agentId: agentId,
                conversationId: conversationId,
                status: status,
                sources: sources,
                priorities: priorities,
                sortBy: sortBy,
                ownerUserId: ownerUserId,
                assigneeUserId: assigneeUserId,
                label: label,
                mergedIntoIssueId: mergedIntoIssueId,
                mergedIntoTicketId: mergedIntoTicketId,
                search: search,
                cursor: cursor
            )
        )
    }

    public func create(
        conversationId: String,
        title: String? = nil,
        qaComment: String? = nil,
        turnComments: [ElevenLabs.TurnCommentRequestModel]? = nil,
        priority: ElevenLabsContracts1.V1.Convai.Issues.Request.Create.Priority? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.issues.create(
            ElevenLabsContracts1.V1.Convai.Issues.Request.Create(conversationId: conversationId, title: title, qaComment: qaComment, turnComments: turnComments, priority: priority)
        )
    }
}
