public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct FollowUpRequests: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public var followUpRequests: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.FollowUpRequests { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.FollowUpRequests {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignFollowUpRequestsResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.followUpRequests.get(campaignId: self.campaignId)
    }
}
