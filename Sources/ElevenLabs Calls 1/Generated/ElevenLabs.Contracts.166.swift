public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct TriageTickets: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var triageTickets: ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.TriageTickets {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        pageSize: Int64? = nil,
        conversationId: String? = nil,
        status: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Status? = nil,
        sources: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Sources]? = nil,
        priorities: [ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.Priorities]? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery.SortBy? = nil,
        ownerUserId: String? = nil,
        assigneeUserId: String? = nil,
        label: String? = nil,
        mergedIntoIssueId: String? = nil,
        mergedIntoTicketId: String? = nil,
        search: String? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentIssuesPageResponseModel {
        try await self.contract.v1.convai.agents.triageTickets.list(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.ListQuery(
                pageSize: pageSize,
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

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        qaComment: String,
        title: String? = nil,
        priority: ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create.Priority? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.agents.triageTickets.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.TriageTickets.Request.Create(qaComment: qaComment, title: title, priority: priority)
        )
    }
}
