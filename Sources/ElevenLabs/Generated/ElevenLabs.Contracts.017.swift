public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public struct Campaigns: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public var campaigns: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public func list(
        pageSize: Int64? = nil,
        status: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Status]? = nil,
        agentId: String? = nil,
        channel: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Channel? = nil,
        mode: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Mode? = nil,
        search: String? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignPageResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.list(
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery(
                pageSize: pageSize,
                status: status,
                agentId: agentId,
                channel: channel,
                mode: mode,
                search: search,
                cursor: cursor
            )
        )
    }
}
