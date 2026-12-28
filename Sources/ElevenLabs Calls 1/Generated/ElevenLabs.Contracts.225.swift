import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Analytics {
    public struct LiveCount: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Analytics {
    public var liveCount: ElevenLabs.Path.V1.Convai.Analytics.LiveCount { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Analytics.LiveCount {
    public func get(agentId: String? = nil, agentIds: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLiveCountResponse {
        try await self.contract.v1.convai.analytics.liveCount.get(ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request.GetQuery(agentId: agentId, agentIds: agentIds))
    }
}
