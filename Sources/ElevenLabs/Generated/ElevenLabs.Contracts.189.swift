public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct Procedures: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var procedures: ElevenLabs.Path.V1.Reception.Agent.Procedures { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Procedures {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionProcedureResponse] {
        try await self.contract.v1.reception.customerFacingAgents.procedures.list(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }

    public func create(name: String, trigger: String, xiWorkspaceId: String, body: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProcedure {
        try await self.contract.v1.reception.customerFacingAgents.procedures.create(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Create(name: name, trigger: trigger, body: body)
        )
    }
}
