import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Branches: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var branches: ElevenLabs.Path.V1.Convai.Agents.Item.Branches { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branches {
    public func list(
        includeArchived: Bool? = nil,
        limit: Int64? = nil,
        page: Int64? = nil,
        includeCommitStatus: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ListResponseAgentBranchSummary {
        try await self.contract.v1.convai.agents.branches.list(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.ListQuery(includeArchived: includeArchived, limit: limit, page: page, includeCommitStatus: includeCommitStatus)
        )
    }

    public func create(
        parentVersionId: String,
        name: String,
        description: String,
        conversationConfig: JSON? = nil,
        platformSettings: JSON? = nil,
        workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
        includeDraft: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentBranchResponseModel {
        try await self.contract.v1.convai.agents.branches.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Create(
                parentVersionId: parentVersionId,
                name: name,
                description: description,
                conversationConfig: conversationConfig,
                platformSettings: platformSettings,
                workflow: workflow,
                includeDraft: includeDraft
            )
        )
    }
}
