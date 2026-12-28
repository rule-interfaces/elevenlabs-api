public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct Leads: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public var leads: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Leads { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Leads {
    public func list(
        pageSize: Int64? = nil,
        search: String? = nil,
        status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Status? = nil,
        disposition: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Disposition]? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignLeadsResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.leads.list(
            campaignId: self.campaignId,
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery(pageSize: pageSize, search: search, status: status, disposition: disposition, cursor: cursor)
        )
    }

    public func create(recipients: [ElevenLabs.SubmitCampaignRecipient]) async throws(ElevenLabs.Failure) -> ElevenLabs.AddLeadsResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.leads.create(
            campaignId: self.campaignId,
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.Create(recipients: recipients)
        )
    }
}
