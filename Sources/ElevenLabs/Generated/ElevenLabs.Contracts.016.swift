public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public struct Config: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public var config: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Config { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Config {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceConfigResponse { try await self.contract.v1.convai.outboundCampaigns.config.get() }

    public func replace(config: ElevenLabs.CampaignConfigInput, expectedVersion: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceConfigResponse {
        try await self.contract.v1.convai.outboundCampaigns.config.replace(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request.Replace(config: config, expectedVersion: expectedVersion))
    }
}
