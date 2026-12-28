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
    public struct StopAll: StopAll.Interface, Sendable {
        public protocol Interface {
            func create() async throws(ElevenLabs.Failure) -> ElevenLabs.StopAllCampaignsResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns/stop-all"
    }
}
