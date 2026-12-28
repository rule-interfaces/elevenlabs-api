public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public struct Submit: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns {
    public var submit: ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.Submit { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.OutboundCampaigns.Campaigns.Submit {
    public func create(
        callName: String,
        agentId: String,
        recipients: [ElevenLabs.SubmitCampaignRecipient],
        channelConfig: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.ChannelConfig,
        scheduledTimeUnix: Int64? = nil,
        timezone: String? = nil,
        branchId: String? = nil,
        environment: String? = nil,
        targetConcurrencyLimit: Int64? = nil,
        idempotencyKey: String? = nil,
        policy: ElevenLabs.PolicyConfigInput? = nil,
        variant: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create.Variant? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.SubmitCampaignResponse {
        try await self.contract.v1.convai.outboundCampaigns.campaigns.submit.create(
            ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit.Request.Create(
                callName: callName,
                agentId: agentId,
                recipients: recipients,
                channelConfig: channelConfig,
                scheduledTimeUnix: scheduledTimeUnix,
                timezone: timezone,
                branchId: branchId,
                environment: environment,
                targetConcurrencyLimit: targetConcurrencyLimit,
                idempotencyKey: idempotencyKey,
                policy: policy,
                variant: variant
            )
        )
    }
}
