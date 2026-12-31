public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Branch: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public func branch(_ branchId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.Branch { .init(contract: contract, agentId: agentId, branchId: branchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AgentBranchResponse { try await self.contract.v1.convai.agents.branches.get(agentId: self.agentId, branchId: self.branchId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        isArchived: Bool? = nil,
        protectionStatus: ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update.ProtectionStatus? = nil,
        autoRebase: Bool? = nil,
        syncBranchId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentBranchResponse {
        try await self.contract.v1.convai.agents.branches.update(
            agentId: self.agentId,
            branchId: self.branchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Update(
                name: name,
                description: description,
                isArchived: isArchived,
                protectionStatus: protectionStatus,
                autoRebase: autoRebase,
                syncBranchId: syncBranchId
            )
        )
    }

    public func rebase(
        sourceBranchId: String? = nil,
        conflictResolutions: [ElevenLabs.ConflictResolution]? = nil,
        branchTipId: String? = nil,
        sourceTipId: String? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.branches.rebase(
            agentId: self.agentId,
            branchId: self.branchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.RebaseQuery(sourceBranchId: sourceBranchId),
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Rebase(conflictResolutions: conflictResolutions, branchTipId: branchTipId, sourceTipId: sourceTipId)
        )
    }

    public func revert(versionId: String, expectedTipVersionId: String) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.branches.revert(
            agentId: self.agentId,
            branchId: self.branchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Request.Revert(versionId: versionId, expectedTipVersionId: expectedTipVersionId)
        )
    }
}
