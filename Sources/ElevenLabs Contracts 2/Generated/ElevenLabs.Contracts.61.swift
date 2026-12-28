public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            var pauseAll: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.PauseAll { get }
            var stopAll: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.StopAll { get }
            var submit: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Submit { get }
            var leads: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads { get }
            var progress: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Progress { get }
            var calls: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls { get }
            var followUpRequests: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.FollowUpRequests { get }
            var export: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Export { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignPageResponse
            func get(campaignId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse
            func pause(campaignId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse
            func resume(campaignId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse
            func stop(campaignId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "pause"
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "resume"
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "stop"
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var status: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Status]?
        public var agentId: String?
        public var channel: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Channel?
        public var mode: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Mode?
        public var search: String?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            status: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Status]? = nil,
            agentId: String? = nil,
            channel: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Channel? = nil,
            mode: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Mode? = nil,
            search: String? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.status = status
            self.agentId = agentId
            self.channel = channel
            self.mode = mode
            self.search = search
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Channel {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case active
        case paused
        case stopping
        case stopped
        case completed
        case failed
        case attention
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery {
    public enum Channel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case phone
        case whatsapp
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice
        case message
    }
}
