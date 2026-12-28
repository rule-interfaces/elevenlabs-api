public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct CustomerFacingAgents: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var customerFacingAgents: ElevenLabs.Path.V1.Reception.CustomerFacingAgents { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.CustomerFacingAgents {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionCustomerFacingAgentResponse] {
        try await self.contract.v1.reception.customerFacingAgents.list(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
