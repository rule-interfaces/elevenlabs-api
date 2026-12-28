public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct Calls: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public var calls: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Calls { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Calls {
    public func list(
        pageSize: Int64? = nil,
        leadId: String? = nil,
        status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Status? = nil,
        callResult: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.CallResult]? = nil,
        stage: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Stage? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignCallsResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.calls.list(
            campaignId: self.campaignId,
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery(pageSize: pageSize, leadId: leadId, status: status, callResult: callResult, stage: stage, cursor: cursor)
        )
    }
}
