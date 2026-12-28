import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch {
    public struct MergePreview: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let sourceBranchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch {
    public var mergePreview: ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch.MergePreview { .init(contract: contract, agentId: agentId, sourceBranchId: sourceBranchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch.MergePreview {
    public func get(targetBranchId: String, force: Bool? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.MergePreviewResponseModel {
        try await self.contract.v1.convai.agents.branches.mergePreview.get(
            agentId: self.agentId,
            sourceBranchId: self.sourceBranchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request.GetQuery(
                targetBranchId: targetBranchId,
                force: force,
                includeProcedureGeneratedWorkflowElements: includeProcedureGeneratedWorkflowElements
            )
        )
    }
}
