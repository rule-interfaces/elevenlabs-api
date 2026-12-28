public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public struct AttentionStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let attentionId: String
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns {
    public func attention(_ attentionId: String) -> ElevenLabs.Path.V1.Convai.OutboundCampaigns.AttentionStep { .init(contract: contract, attentionId: attentionId) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.AttentionStep {
    public func retry() async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionView { try await self.contract.v1.convai.outboundCampaigns.attention.retry(attentionId: self.attentionId) }

    public func resolve(resolution: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionView {
        try await self.contract.v1.convai.outboundCampaigns.attention.resolve(
            attentionId: self.attentionId,
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.Resolve(resolution: resolution)
        )
    }
}
