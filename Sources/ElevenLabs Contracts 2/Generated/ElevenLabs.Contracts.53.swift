public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PauseAll: PauseAll.Interface, Sendable {
        public protocol Interface {
            func create() async throws(ElevenLabs.Failure) -> ElevenLabs.PauseAllCampaignsResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns/pause-all"
    }
}
