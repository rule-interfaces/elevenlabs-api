public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Agents {
    public struct Summaries: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Agents {
    public var summaries: ElevenLabs.Path.V1.Convai.Agents.Summaries { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Summaries {
    public func get(agentIds: [String]) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts1.V1.Convai.Agents.Summaries.Reply.Get] {
        try await self.contract.v1.convai.agents.summaries.get(ElevenLabsContracts1.V1.Convai.Agents.Summaries.Request.GetQuery(agentIds: agentIds))
    }
}
