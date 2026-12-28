public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attention: Attention.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionPageResponse
            func retry(attentionId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionView
            func resolve(attentionId: String, _ request: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.Resolve) async throws(ElevenLabs.Failure) -> ElevenLabs.AttentionView
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/attention"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/attention"
        \.attentionId
        "retry"
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Resolve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/attention"
        \.attentionId
        "resolve"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request.Resolve.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var campaignId: String?
        public var includeResolved: Bool?
        public var pageSize: Int64?
        public var cursor: String?

        public init(campaignId: String? = nil, includeResolved: Bool? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.campaignId = campaignId
            self.includeResolved = includeResolved
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Attention.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resolve: Hashable, Sendable, JSON.Coded {
        public var resolution: String

        public init(resolution: String) {
            self.resolution = resolution
        }
    }
}
