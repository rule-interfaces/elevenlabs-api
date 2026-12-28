public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public struct Export: Sendable {
        package let contract: ElevenLabsContracts.API
        package let campaignId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign {
    public var export: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Export { .init(contract: contract, campaignId: campaignId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaign.Export {
    public func get(limit: Int64? = nil) async throws(ElevenLabs.Failure) -> String {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.export.get(
            campaignId: self.campaignId,
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request.GetQuery(limit: limit)
        )
    }
}
