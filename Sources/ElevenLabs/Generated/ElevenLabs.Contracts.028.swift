public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct Lead: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
        package let leadId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public func lead(_ leadId: String) -> ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Lead { .init(contract: contract, campaignId: campaignId, leadId: leadId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Lead {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.LeadDetailResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.leads.get(campaignId: self.campaignId, leadId: self.leadId)
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.SuppressLeadResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.leads.delete(campaignId: self.campaignId, leadId: self.leadId)
    }
}
