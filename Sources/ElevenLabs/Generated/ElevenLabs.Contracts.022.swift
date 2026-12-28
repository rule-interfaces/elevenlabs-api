public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public struct Campaign: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public func campaign(_ campaignId: String) -> ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.get(campaignId: self.campaignId) }

    public func pause() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.pause(campaignId: self.campaignId) }

    public func resume() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.resume(campaignId: self.campaignId) }

    public func stop() async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.stop(campaignId: self.campaignId) }
}
