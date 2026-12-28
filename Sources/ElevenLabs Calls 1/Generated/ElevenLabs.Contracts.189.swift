import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
    public struct Visibility: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
        package let procedureId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
    public var visibility: ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Visibility { .init(contract: contract, agentId: agentId, branchId: branchId, procedureId: procedureId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Visibility {
    public func update(visibility: ElevenLabs.ProcedureVisibilityInput? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.visibility.update(
            agentId: self.agentId,
            branchId: self.branchId,
            procedureId: self.procedureId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Visibility.Request.Update(visibility: visibility)
        )
    }
}
