public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai {
    public struct Issue: Sendable {
        package let contract: ElevenLabsContracts.API
        package let issueId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func issue(_ issueId: String) -> ElevenLabs.Path.V1.Convai.Issue { .init(contract: contract, issueId: issueId) }
}

extension ElevenLabs.Path.V1.Convai.Issue {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel { try await self.contract.v1.convai.issues.get(issueId: self.issueId) }

    public func update(
        title: String? = nil,
        qaComment: String? = nil,
        status: ElevenLabsContracts1.V1.Convai.Issues.Request.Update.Status? = nil,
        assigneeUserId: String? = nil,
        priority: ElevenLabsContracts1.V1.Convai.Issues.Request.Update.Priority? = nil,
        labels: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.issues.update(
            issueId: self.issueId,
            ElevenLabsContracts1.V1.Convai.Issues.Request.Update(title: title, qaComment: qaComment, status: status, assigneeUserId: assigneeUserId, priority: priority, labels: labels)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.issues.delete(issueId: self.issueId) }

    public func comments(comment: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.issues.comments(issueId: self.issueId, ElevenLabsContracts1.V1.Convai.Issues.Request.Comments(comment: comment))
    }

    public func merge(sourceIssueIds: [String], sourceTicketIds: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.issues.merge(issueId: self.issueId, ElevenLabsContracts1.V1.Convai.Issues.Request.Merge(sourceIssueIds: sourceIssueIds, sourceTicketIds: sourceTicketIds))
    }

    public func turnComments(turnIndex: Int64, comment: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentIssueResponseModel {
        try await self.contract.v1.convai.issues.turnComments(issueId: self.issueId, ElevenLabsContracts1.V1.Convai.Issues.Request.TurnComments(turnIndex: turnIndex, comment: comment))
    }
}
