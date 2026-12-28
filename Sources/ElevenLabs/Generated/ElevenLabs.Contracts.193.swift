public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct TransferRules: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var transferRules: ElevenLabs.Path.V1.Reception.Agent.TransferRules { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.TransferRules {
    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionTransferRule {
        try await self.contract.v1.reception.customerFacingAgents.transferRules.create(agentId: self.agentId, headers, request)
    }
}
