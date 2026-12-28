public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public struct StopAll: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public var stopAll: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.StopAll { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.StopAll {
    public func create() async throws(ElevenLabs.Failure) -> ElevenLabs.StopAllCampaignsResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.stopAll.create() }
}
