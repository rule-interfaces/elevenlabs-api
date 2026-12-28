import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct HoldAudio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var holdAudio: ElevenLabs.Path.V1.Convai.Agents.Item.HoldAudio { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.HoldAudio {
    public func create(holdAudioFile: HTTP.Body.Multipart.File) async throws(ElevenLabs.Failure) -> ElevenLabs.PostAgentHoldAudioResponseModel {
        try await self.contract.v1.convai.agents.holdAudio.create(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create(holdAudioFile: holdAudioFile))
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteAgentHoldAudioResponseModel { try await self.contract.v1.convai.agents.holdAudio.delete(agentId: self.agentId) }
}
