public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai {
    public struct OutboundCampaigns: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var outboundCampaigns: ElevenLabs.Path.V1.Convai.OutboundCampaigns { .init(contract: contract) }
}
