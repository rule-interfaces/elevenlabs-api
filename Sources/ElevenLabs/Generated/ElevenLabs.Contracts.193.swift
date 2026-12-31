public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct Procedure: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let procedureId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public func procedure(_ procedureId: String) -> ElevenLabs.Path.V1.Reception.Agent.Procedure { .init(contract: contract, agentId: agentId, procedureId: procedureId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Procedure {
    public func replace(name: String, trigger: String, xiWorkspaceId: String, body: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProcedure {
        try await self.contract.v1.reception.customerFacingAgents.procedures.replace(
            agentId: self.agentId,
            procedureId: self.procedureId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Replace(name: name, trigger: trigger, body: body)
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.customerFacingAgents.procedures.delete(
            agentId: self.agentId,
            procedureId: self.procedureId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
