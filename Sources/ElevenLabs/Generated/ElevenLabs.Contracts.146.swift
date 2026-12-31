public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct AgentInfo: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var agentInfo: ElevenLabs.Path.V1.Reception.AgentInfo { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.AgentInfo {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAgentInfoResponse {
        try await self.contract.v1.reception.agentInfo.get(ElevenLabsContracts5.V1.Reception.AgentInfo.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        xiWorkspaceId: String,
        businessName: String? = nil,
        businessCountry: String? = nil,
        businessDescription: String? = nil,
        timezone: String? = nil,
        currency: ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace.Currency? = nil,
        operatingHours: ElevenLabs.WorkingHours? = nil,
        toolCallSound: ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace.ToolCallSound? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAgentInfoResponse {
        try await self.contract.v1.reception.agentInfo.replace(
            ElevenLabsContracts5.V1.Reception.AgentInfo.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace(
                businessName: businessName,
                businessCountry: businessCountry,
                businessDescription: businessDescription,
                timezone: timezone,
                currency: currency,
                operatingHours: operatingHours,
                toolCallSound: toolCallSound
            )
        )
    }
}
