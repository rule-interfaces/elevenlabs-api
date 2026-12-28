public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundCampaigns: OutboundCampaigns.Interface, Sendable {
        public protocol Interface {
            var config: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config { get }
            var campaigns: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns { get }
            var attention: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns: HTTP.Interface {}
