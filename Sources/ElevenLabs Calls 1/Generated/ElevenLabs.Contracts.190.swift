import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Version: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let versionId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public func version(_ versionId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item.Version { .init(contract: contract, agentId: agentId, versionId: versionId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Version {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AgentVersionMetadata { try await self.contract.v1.convai.agents.versions.get(agentId: self.agentId, versionId: self.versionId) }
}
