import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Fact: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let factId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public func fact(_ factId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Fact { .init(contract: contract, agentId: agentId, factId: factId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Fact {
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.agents.userMemory.facts.delete(agentId: self.agentId, factId: self.factId) }
}
