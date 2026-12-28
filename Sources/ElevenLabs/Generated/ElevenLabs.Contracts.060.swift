public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai {
    public struct AgentqaTicket: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentqaTicketId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func agentqaTicket(_ agentqaTicketId: String) -> ElevenLabs.Path.V1.Convai.AgentqaTicket { .init(contract: contract, agentqaTicketId: agentqaTicketId) }
}

extension ElevenLabs.Path.V1.Convai.AgentqaTicket {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel { try await self.contract.v1.convai.triageTickets.get(agentqaTicketId: self.agentqaTicketId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        title: String? = nil,
        qaComment: String? = nil,
        status: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Status? = nil,
        assigneeUserId: String? = nil,
        priority: ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update.Priority? = nil,
        labels: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.triageTickets.update(
            agentqaTicketId: self.agentqaTicketId,
            ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Update(title: title, qaComment: qaComment, status: status, assigneeUserId: assigneeUserId, priority: priority, labels: labels)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.triageTickets.delete(agentqaTicketId: self.agentqaTicketId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func comments(comment: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.triageTickets.comments(agentqaTicketId: self.agentqaTicketId, ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Comments(comment: comment))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func merge(sourceIssueIds: [String], sourceTicketIds: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.triageTickets.merge(
            agentqaTicketId: self.agentqaTicketId,
            ElevenLabsContracts1.V1.Convai.TriageTickets.Request.Merge(sourceIssueIds: sourceIssueIds, sourceTicketIds: sourceTicketIds)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func turnComments(turnIndex: Int64, comment: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.triageTickets.turnComments(
            agentqaTicketId: self.agentqaTicketId,
            ElevenLabsContracts1.V1.Convai.TriageTickets.Request.TurnComments(turnIndex: turnIndex, comment: comment)
        )
    }
}
