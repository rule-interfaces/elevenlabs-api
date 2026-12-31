import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Drafts: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var drafts: ElevenLabs.Path.V1.Convai.Agents.Item.Drafts { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Drafts {
    public func create(
        branchId: String,
        conversationConfig: JSON,
        platformSettings: JSON,
        workflow: ElevenLabs.AgentWorkflowRequestModel,
        name: String,
        tags: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.drafts.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.CreateQuery(branchId: branchId),
            ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.Create(conversationConfig: conversationConfig, platformSettings: platformSettings, workflow: workflow, name: name, tags: tags)
        )
    }

    public func delete(branchId: String) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.drafts.delete(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Drafts.Request.DeleteQuery(branchId: branchId))
    }
}
