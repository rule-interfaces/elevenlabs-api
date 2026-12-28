public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct Progress: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public var progress: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Progress { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Progress {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignProgressResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.progress.get(campaignId: self.campaignId)
    }
}
