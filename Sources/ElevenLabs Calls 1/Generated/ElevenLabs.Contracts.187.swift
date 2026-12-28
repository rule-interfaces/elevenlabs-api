import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public struct Procedure: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
        package let procedureId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public func procedure(_ procedureId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
        .init(contract: contract, agentId: agentId, branchId: branchId, procedureId: procedureId)
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
    public func get(versionId: String? = nil, agentVersionId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureAtVersionResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.get(
            agentId: self.agentId,
            branchId: self.branchId,
            procedureId: self.procedureId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.GetQuery(versionId: versionId, agentVersionId: agentVersionId)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.branches.procedures.delete(agentId: self.agentId, branchId: self.branchId, procedureId: self.procedureId)
    }
}
