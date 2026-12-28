public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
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
        _ headers: ElevenLabsContracts5.V1.Reception.AgentInfo.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.AgentInfo.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAgentInfoResponse {
        try await self.contract.v1.reception.agentInfo.replace(headers, request)
    }
}
