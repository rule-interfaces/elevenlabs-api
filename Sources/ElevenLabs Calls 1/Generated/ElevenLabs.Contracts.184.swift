import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public struct RebasePreview: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public var rebasePreview: ElevenLabs.Path.V1.Convai.Agents.Item.Branch.RebasePreview { .init(contract: contract, agentId: agentId, branchId: branchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.RebasePreview {
    public func get(sourceBranchId: String? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.MergePreviewResponseModel {
        try await self.contract.v1.convai.agents.branches.rebasePreview.get(
            agentId: self.agentId,
            branchId: self.branchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request.GetQuery(
                sourceBranchId: sourceBranchId,
                includeProcedureGeneratedWorkflowElements: includeProcedureGeneratedWorkflowElements
            )
        )
    }
}
