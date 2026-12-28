import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Erase: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public var erase: ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Erase { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Erase {
    public func create(userId: String, optOut: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.EraseUserMemoryResponseModel {
        try await self.contract.v1.convai.agents.userMemory.erase.create(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase.Request.Create(userId: userId, optOut: optOut))
    }
}
