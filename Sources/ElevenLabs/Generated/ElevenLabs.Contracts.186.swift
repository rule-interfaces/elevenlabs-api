public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Agent: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func agent(_ agentId: String) -> ElevenLabs.Path.V1.Reception.Agent { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public func update(
        xiWorkspaceId: String,
        config: ElevenLabs.ReceptionCustomerFacingConfigPatch? = nil,
        name: String? = nil,
        widget: ElevenLabs.ReceptionWidgetAppearance? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionCustomerFacingAgentResponse {
        try await self.contract.v1.reception.customerFacingAgents.update(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.Update(config: config, name: name, widget: widget)
        )
    }

    public func activate(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionCustomerFacingAgentResponse {
        try await self.contract.v1.reception.customerFacingAgents.activate(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
