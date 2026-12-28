public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(campaignId: String, _ query: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request.GetQuery) async throws(ElevenLabs.Failure) -> String
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "export"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}
