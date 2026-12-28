public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Support {
    public struct Policy: Sendable {
        package let contract: ElevenLabsContracts.API
        package let policyId: String
    }
}

extension ElevenLabs.Path.V1.Support {
    public func policy(_ policyId: String) -> ElevenLabs.Path.V1.Support.Policy { .init(contract: contract, policyId: policyId) }
}

extension ElevenLabs.Path.V1.Support.Policy {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse { try await self.contract.v1.support.slaPolicies.get(policyId: self.policyId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        targets: [ElevenLabs.TicketSLAPolicyTargetInput]? = nil,
        archived: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse {
        try await self.contract.v1.support.slaPolicies.update(
            policyId: self.policyId,
            ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Update(name: name, description: description, targets: targets, archived: archived)
        )
    }
}
