public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public struct Attention: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public var attention: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Attention { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Attention {
    public func list(campaignId: String? = nil, includeResolved: Bool? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionPageResponse {
        try await self.contract.v1.convai.outboundCampaigns.attention.list(
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.ListQuery(campaignId: campaignId, includeResolved: includeResolved, pageSize: pageSize, cursor: cursor)
        )
    }
}
