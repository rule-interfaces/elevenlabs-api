import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct SourceBranch: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let sourceBranchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public func sourceBranch(_ sourceBranchId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch { .init(contract: contract, agentId: agentId, sourceBranchId: sourceBranchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SourceBranch {
    public func merge(
        targetBranchId: String,
        archiveSourceBranch: Bool? = nil,
        force: Bool? = nil,
        conflictResolutions: [ElevenLabs.ConflictResolution]? = nil,
        sourceTipId: String? = nil,
        targetTipId: String? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.branches.merge(
            agentId: self.agentId,
            sourceBranchId: self.sourceBranchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.MergeQuery(targetBranchId: targetBranchId),
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Merge(
                archiveSourceBranch: archiveSourceBranch,
                force: force,
                conflictResolutions: conflictResolutions,
                sourceTipId: sourceTipId,
                targetTipId: targetTipId
            )
        )
    }
}
