public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Progress: Progress.Interface, Sendable {
        public protocol Interface {
            func get(campaignId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignProgressResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "progress"
    }
}
