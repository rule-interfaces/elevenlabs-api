public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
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

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Leads: Leads.Interface, Sendable {
        public protocol Interface {
            func list(
                campaignId: String,
                _ query: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignLeadsResponse
            func create(campaignId: String, _ request: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddLeadsResponse
            func get(campaignId: String, leadId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.LeadDetailResponse
            func delete(campaignId: String, leadId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SuppressLeadResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "leads"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "leads"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "leads"
        \.leadId
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "leads"
        \.leadId
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Status?
        public var disposition: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Disposition]?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            search: String? = nil,
            status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Status? = nil,
            disposition: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Disposition]? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.search = search
            self.status = status
            self.disposition = disposition
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipients: [ElevenLabs.SubmitCampaignRecipient]

        public init(recipients: [ElevenLabs.SubmitCampaignRecipient]) {
            self.recipients = recipients
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery.Disposition {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case finished
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Leads.Request.ListQuery {
    public enum Disposition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case campaignEnded = "campaign_ended"
        case removed
        case doNotCall = "do_not_call"
        case completed
        case cancelled
        case suppressed
        case attemptCeilingReached = "attempt_ceiling_reached"
        case callbackCeilingReached = "callback_ceiling_reached"
        case redirectCeilingReached = "redirect_ceiling_reached"
        case permissionNotGranted = "permission_not_granted"
        case permissionDeclined = "permission_declined"
        case permissionRequestBlocked = "permission_request_blocked"
        case permissionExpired = "permission_expired"
        case callbackTimeInvalid = "callback_time_invalid"
        case redirectNumberInvalid = "redirect_number_invalid"
        case couldntProcess = "couldnt_process"
    }
}
