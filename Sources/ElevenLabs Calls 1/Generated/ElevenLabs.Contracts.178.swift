import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public struct Export: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory {
    public var export: ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Export { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.UserMemory.Export {
    public func create(userId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ExportUserMemoryResponseModel {
        try await self.contract.v1.convai.agents.userMemory.export.create(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export.Request.Create(userId: userId))
    }
}
