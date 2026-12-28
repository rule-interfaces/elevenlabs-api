import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public struct Procedures: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch {
    public var procedures: ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures { .init(contract: contract, agentId: agentId, branchId: branchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures {
    public func list(agentVersionId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ListProceduresResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.list(
            agentId: self.agentId,
            branchId: self.branchId,
            ElevenLabsContracts1.V1.Convai.Agents.Branches.Procedures.Request.ListQuery(agentVersionId: agentVersionId)
        )
    }

    public func create(_ request: ElevenLabs.CreateProcedureRequestModel) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateProcedureResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.create(agentId: self.agentId, branchId: self.branchId, request)
    }
}
