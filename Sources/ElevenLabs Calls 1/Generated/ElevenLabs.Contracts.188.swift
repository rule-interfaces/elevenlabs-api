public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import JSON

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
    public struct Draft: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
        package let procedureId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure {
    public var draft: ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Draft { .init(contract: contract, agentId: agentId, branchId: branchId, procedureId: procedureId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedure.Draft {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.draft.get(agentId: self.agentId, branchId: self.branchId, procedureId: self.procedureId)
    }

    public func update(
        name: String,
        content: String,
        type: ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update.TypeValue,
        trigger: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ProcedureDraftResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.draft.update(
            agentId: self.agentId,
            branchId: self.branchId,
            procedureId: self.procedureId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Draft.Request.Update(name: name, content: content, type: type, trigger: trigger)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agents.branches.procedures.draft.delete(agentId: self.agentId, branchId: self.branchId, procedureId: self.procedureId)
    }
}
