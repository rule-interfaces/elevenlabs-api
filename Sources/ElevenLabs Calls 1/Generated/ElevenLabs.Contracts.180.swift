import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Entity: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let entityId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public func entity(_ entityId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Entity { .init(contract: contract, agentId: agentId, entityId: entityId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Entity {
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.agents.userMemory.entities.delete(agentId: self.agentId, entityId: self.entityId) }
}
