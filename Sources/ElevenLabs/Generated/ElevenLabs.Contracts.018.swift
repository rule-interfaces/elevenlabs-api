public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public struct PauseAll: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public var pauseAll: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.PauseAll { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.PauseAll {
    public func create() async throws(ElevenLabs.Failure) -> ElevenLabs.PauseAllCampaignsResponse { try await self.contract.v1.convai.outboundCampaigns.campaigns.pauseAll.create() }
}
